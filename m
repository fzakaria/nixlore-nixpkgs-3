From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 19.09 upgrade may change network interface naming
Date: Sun, 13 Oct 2019 16:06:52 +0000
Message-ID: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS 19.09 updates systemd from version 239 to version 243 which comes with a changed network device naming algorithm which can result in hosts coming up with different interface names after upgrading NixOS 19.09. In turn, this means previously set up network configuration may no longer apply and thus the host might loose network connectivity.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade NixOS to 19.09, for example using the procedure [outlined](https://nixos.org/nixos/manual/index.html#sec-upgrading) in the manual.
2. Reboot to apply the OS upgrade
3. Observe machine enacting unexpected network behavior, for example missing network connectivity, unreachability from the outside, etc.

Of course, step 3 happens depending on whether the new interface naming algorithm decides to generate a new name for the hardware configuration or not.

**Expected behavior**
I don't have a problem with the interface names changing in itself, just that it should be explicitly considered for the upgrade procedure to NixOS 19.09. For this I can come up with two potential solutions:
1. Explicitly mention in the release notes that the upgrade to systemd 243 may result in interface names changing and suggest a procedure for administrators to check interface names before rebooting after the upgrade.
2. Change default systemd configuration to keep using old interface naming algorithm. See section *Additional context* for more info.

**Additional context**
Luckily, systemd make changes to the interface naming algorithm explicit and keep old versions around for backwards compatibility. Previous versions are documented in [systemd.net-naming-scheme(7)](https://www.freedesktop.org/software/systemd/man/systemd.net-naming-scheme.html#History) and can be configured with the [`net-naming-scheme` kernel parameter](https://www.freedesktop.org/software/systemd/man/systemd-udevd.service.html#net.naming-scheme=).

**Workaround**
In case one is affected by the changing network interface name and depends on network connectivity to access a machine (such as a remote server) and doesn't have access to out-of-band management, but has to use a crappy rescue image one can change the interface naming using the kernel command line by `net-naming-scheme=` in `/etc/nixos/configuration.nix`:
```
boot.kernelParams = [ "net.naming-scheme=v239" ];
```
or by doing a quick'n'dirty edit to the grub config at `/boot/grub/grub.cfg`:
```
# ...
menuentry "NisOS - Default" {
  # ...
  linux ... net.naming-scheme=v239
  # ...
}
# ...
```
`v239` switches to the version of the algorithm used by the systemd version included in NixOS 19.03.

**Metadata**
```
# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.789.7952807791d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(wlhlm): `""`
 - channels(root): `"nixos-19.09.789.7952807791d, nixpkgs-19.03.173394.147bd882fc6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute: nixos.systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71086
