From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: start zpool-expand-pools with multi-user.target
Date: Tue, 22 Dec 2026 23:01:54 +0000
Message-ID: <606115.c7971065039@nixpkgs.nixlore.dev>
In-Reply-To: <606115@nixpkgs.nixlore.dev>
References: <606115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606115#issuecomment-7971065039
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens here is original issue: https://github.com/NixOS/nixpkgs/issues/495691#issue-4009045239

here is my deeper explanation:

lets suppose `wantedBy` is the answer to question: “Which target should ask systemd to start this service?”

Target might be:
1. `multi-user.target` - Normal operation with system services running. A graphical boot also brings in this target, so it covers both servers and desktops.
2. `rescue.target` - Basic services, mounted filesystems, and a shell for an administrator to inspect or repair the machine.
3. `default.target` - An alias for the target selected as the boot default. It usually points to a normal target, but it can point to rescue.

On my ZFS test VM, setting `rescue.target` as the default started `zpool-expand-pools.service`, even though `multi-user.target` was inactive.
My patch kept expansion out of that rescue boot and preserved it during normal operation. That’s the concrete reason behind the [issue](https://github.com/NixOS/nixpkgs/issues/495691#issue-4009045239).

### How I tested this

I set `rescue.target` as the default boot target and enabled `services.zfs.expandOnBoot = "all"`.
Before the patch, the VM booted into rescue mode and the journal showed that `zpool-expand-pools.service` had already run. `multi-user.target` was still inactive.

I repeated the same boot with the patch, then did one normal boot to check that the service still starts when expected.

| Boot | rescue.target | multi-user.target | Journal for zpool-expand-pools.service |
|---|---|---|---|
| Before patch, rescue | active | inactive | Finished Expand specified ZFS pools. |
| After patch, rescue | active | inactive | -- No entries -- |
| After patch, normal | inactive | active | Finished Expand specified ZFS pools. |

### Reproduce locally

1. On an x86_64 Linux machine with Nix and KVM, create a directory for the VM config.
```
mkdir -p ~/zfs-rescue-repro
cd ~/zfs-rescue-repro

cat > rescue.nix <<'EOF'
{
  networking.hostName = "zfs-lab";
  networking.hostId = "00000000";
  boot.supportedFilesystems = [ "zfs" ];
  services.zfs.expandOnBoot = "all";
  systemd.defaultUnit = "rescue.target";

  virtualisation.vmVariant.virtualisation = {
    graphics = false;
    diskImage = null;
  };
  users.users.root.initialPassword = "vm-test";
  system.stateVersion = "26.11";
}
EOF
```
2. Build the rescue VM at the parent commit and at the PR commit. Both builds use the same rescue.nix.
```
archive=https://github.com/NixOS/nixpkgs/archive
before=f926a6640449242e16a25fcda5f7f1f21ab92d04
after=fe24cd1da0e267203cc518a56f83589fdc745b6e

nix-build '<nixpkgs/nixos>' -A vm -I "nixpkgs=$archive/$before.tar.gz" -I "nixos-config=$PWD/rescue.nix" -o before

nix-build '<nixpkgs/nixos>' -A vm -I "nixpkgs=$archive/$after.tar.gz" -I "nixos-config=$PWD/rescue.nix" -o after
```
3. Start `./before/bin/run-zfs-lab-vm`. At the rescue prompt, enter vm-test and run these commands inside the VM:
```
systemctl is-active rescue.target
systemctl is-active multi-user.target
journalctl -b -u zpool-expand-pools.service --no-pager
```
Press Ctrl+A, then x to return to the host.
Start ./after/bin/run-zfs-lab-vm and repeat the three commands.
Both boots should reach rescue mode.
The service should appear in the journal only on the first boot.

4. For the normal boot, keep the patched revision and change just the default target.
```
sed 's/"rescue.target"/"multi-user.target"/' rescue.nix > normal.nix

nix-build '<nixpkgs/nixos>' -A vm -I "nixpkgs=$archive/$after.tar.gz" -I "nixos-config=$PWD/normal.nix" -o normal

./normal/bin/run-zfs-lab-vm
```
Log in as root with password vm-test and run the same three commands. `multi-user.target` should be active and the journal should show that the service ran.

The VMs had no ZFS pools attached. This test checks which boot starts the service. It does not exercise pool resizing.
