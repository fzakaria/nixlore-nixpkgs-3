From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot start borgbackup job timers
Date: Thu, 03 Oct 2019 21:43:21 +0000
Message-ID: <70351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70351
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I try to run borgbackup I get the following error:
```
-- Logs begin at Fri 2019-08-16 01:48:03 CEST, end at Thu 2019-10-03 23:35:32 CEST. --
ott 03 22:02:15 nixos systemd[7629]: borgbackup-job-paki.service: Failed to set up mount namespacing: /run/systemd/unit-root/run/media/paki/TOSHIBA: No such file or directory
ott 03 22:02:15 nixos systemd[7629]: borgbackup-job-paki.service: Failed at step NAMESPACE spawning /nix/store/g36pbc8v5jgvmjpr0v4qiag9d0ji364j-unit-script-borgbackup-job-paki-start: No such file or directory
ott 03 22:31:27 nixos systemd[16526]: borgbackup-job-paki.service: Failed to set up mount namespacing: /run/systemd/unit-root/media/TOSHIBA: No such file or directory
ott 03 22:31:27 nixos systemd[16526]: borgbackup-job-paki.service: Failed at step NAMESPACE spawning /nix/store/g36pbc8v5jgvmjpr0v4qiag9d0ji364j-unit-script-borgbackup-job-paki-start: No such file or directory
```
Also:
```
systemctl start borgbackup-job-paki.service                                                 
Failed to allocate directory watch: Too many open files
Failed to start borgbackup-job-paki.service: Unit -.mount is masked.
```
**To Reproduce**
Steps to reproduce the behavior:
Add the following options
```
{config,...}:
{
  services.borgbackup.jobs.paki={
    compression="zstd";
    paths=["/home/paki" "/etc/nixos"];
    encryption={
      mode="keyfile-blake2";
      passCommand="cat /home/paki/.pass";
    };
    exclude=[
      "/home/*/Scaricati" "/home/*/.local/share/Trash/" 
      "**/.Trash" "/home/*/.cache" "/home/*/.compose-cache"];
    # prune.keep={
    #   within = "1d"; # Keep all archives from the last day
    #   daily = 7;
    #   weekly = 4;
    #   monthly = -1;  # Keep at least one archive for each month
    # };
    repo="/media/paki-disk/borg/";
    user="paki";
    startAt="23:30";
  };
  services.udev.extraRules=''
    ENV{ID_FS_USAGE}=="filesystem|other|crypto", ENV{UDISKS_FILESYSTEM_SHARED}="1"
  '';

}
```

Then `nixos-reload switch&&systemctl start borgbackup-jobs-paki.service`

**Expected behavior**
Backup start withoutany problems



**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.17, NixOS, 20.03pre194293.2436c27541b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20190922_382aa05`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - channels(paki): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  -services.borgbackup.jobs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70351
