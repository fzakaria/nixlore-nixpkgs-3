From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/unifi controller: mongod crashes immediately (Raspberry Pi; aarch64)
Date: Sat, 07 Dec 2019 04:35:36 +0000
Message-ID: <75133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75133
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unifi controller service does not work because mongodb coredumps immediately.

**To Reproduce**
```
services.unifi = {
    enable = true;
    unifiPackage = pkgs.unifiStable;
    openPorts = true;
    jrePackage = pkgs.jre8_headless;
  };
```
**Additional context**
```
[root@rpi:~]# systemctl status unifi
● unifi.service - UniFi controller daemon
   Loaded: loaded (/nix/store/fy5spfhm6rsfqizi08fqihknxza816m1-unit-unifi.service/unifi.service; enabled; vendor preset: enabled)
   Active: active (running) since Fri 2019-12-06 22:13:22 CST; 3min 0s ago
  Process: 771 ExecStartPre=/nix/store/0mv4hzai2vk75h2528k34ms5i7pxhzly-unit-script-unifi-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 779 (java)
       IP: 47.9K in, 14.6K out
    Tasks: 22
   Memory: 272.7M
      CPU: 1min 7.886s
   CGroup: /system.slice/unifi.service
           ├─ 779 java -jar /var/lib/unifi/lib/ace.jar start
           └─1099 bin/mongod --version

Dec 06 22:16:01 rpi systemd-coredump[1030]: Process 1028 (mongod) of user 183 dumped core.
Dec 06 22:16:04 rpi systemd-coredump[1033]: Process 1031 (mongod) of user 183 dumped core.
Dec 06 22:16:06 rpi systemd-coredump[1048]: Process 1046 (mongod) of user 183 dumped core.
Dec 06 22:16:09 rpi systemd-coredump[1051]: Process 1049 (mongod) of user 183 dumped core.
Dec 06 22:16:12 rpi systemd-coredump[1066]: Process 1064 (mongod) of user 183 dumped core.
Dec 06 22:16:14 rpi systemd-coredump[1069]: Process 1067 (mongod) of user 183 dumped core.
Dec 06 22:16:19 rpi systemd-coredump[1085]: Process 1083 (mongod) of user 183 dumped core.
Dec 06 22:16:20 rpi systemd-coredump[1088]: Process 1086 (mongod) of user 183 dumped core.
Dec 06 22:16:24 rpi systemd-coredump[1101]: Process 1099 (mongod) of user 183 dumped core.
Dec 06 22:16:26 rpi systemd-coredump[1106]: Process 1104 (mongod) of user 183 dumped core.
```
There is nothing useful in the log other than a series of
```
[2019-12-06T21:30:53,998] <db-server> INFO  db     - DbServer stopped
```
mongod.log is empty.

I found working mongodb in an older nixpkgs (one of the prior generations I haven't GC'd yet) so now I have this in my configuration.nix (using the approach from [this post](https://discourse.nixos.org/t/specifying-unstable-commit-directly-in-configuration-nix/3366/2?u=alexv)):
```
 services.unifi = {
    enable = true;
    unifiPackage = pkgs.unifiStable;
    openPorts = true;

    mongodbPackage = let
      channelRelease = "nixos-19.09pre190687.3f4144c30a6";  # last known working mongo
      channelName = "unstable";
      url = "https://releases.nixos.org/nixos/${channelName}/${channelRelease}/nixexprs.tar.xz";
      sha256 = "040f16afph387s0a4cc476q3j0z8ik2p5bjyg9w2kkahss1d0pzm";

      pinnedNixpkgsFile = builtins.fetchTarball {
        inherit url sha256;
      };

      pinnedNixpkgs = import pinnedNixpkgsFile {};
    in pinnedNixpkgs.mongodb;

    jrePackage = pkgs.jre8_headless;
  };
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
  - unifi-controller
  - mongodb
# a list of nixos modules affected by the problem
module: unifi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75133
