From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesos service script missing \
Date: Mon, 14 Mar 2016 22:14:39 +0000
Message-ID: <13925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13925
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux mesos1 3.18.21 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
- System: 16.09pre78722.11c486c (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "15.09.1119.f6d1666"
## Describe your issue here

I'm attempting to use nixops to deploy a mesos cluster. However, I noticed that the produced init script is missing a backslash.

This is the produced service script.

``` bash
[Unit]
After=network-interfaces.target
Description=Mesos Master

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/0b0y9jz2b1q0hlf40p50ygrj2vhbk0fq-glibc-locales-2.23/lib/locale/locale-archive"
Environment="PATH=/nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin:/nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin:/nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/bin:/nix/store/wgy9kf7z23wd422nirlylq0whhy49ipw-gnused-4.2.2/bin:/nix/store/ncx9b20bpm584kbrp2gvzmdvsgvmgj2c-systemd-229/bin:/nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/sbin:/nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/sbin:/nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/sbin:/nix/store/wgy9kf7z23wd422nirlylq0whhy49ipw-gnused-4.2.2/sbin:/nix/store/ncx9b20bpm584kbrp2gvzmdvsgvmgj2c-systemd-229/sbin"
Environment="TZDIR=/nix/store/ahfhgqrn621xs458dx8wp9lxr66fm609-tzdata-2015g/share/zoneinfo"



ExecStart=/nix/store/9hlhf66izzahsl293b4n5cmsibdrhm2y-mesos-0.27.1/bin/mesos-master \
  --port=5050 \
  --zk=zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos
 --registry=replicated_log --quorum=2 \
  --work_dir=/var/lib/mesos/master \
  --logging_level=INFO \


ExecStartPre=/nix/store/b6xzr9imi35sjdzbf2cfaygpv8n55fxy-unit-script/bin/mesos-master-pre-start
PermissionsStartOnly=true
Restart=on-failure
```
### Expected result

``` bash
ExecStart=/nix/store/9hlhf66izzahsl293b4n5cmsibdrhm2y-mesos-0.27.1/bin/mesos-master \
  --port=5050 \
  --zk=zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos \
 --registry=replicated_log --quorum=2 \
  --work_dir=/var/lib/mesos/master \
  --logging_level=INFO \
```
### Actual result

``` bash
ExecStart=/nix/store/9hlhf66izzahsl293b4n5cmsibdrhm2y-mesos-0.27.1/bin/mesos-master \
  --port=5050 \
  --zk=zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos
 --registry=replicated_log --quorum=2 \
  --work_dir=/var/lib/mesos/master \
  --logging_level=INFO \
```

Note the missing `\` at the end of `--zk=zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos`
### Steps to reproduce

``` bash
  mesos1 =
    { config, pkgs, ... }:
    { services.mesos.master.enable = true;
      services.mesos.master.zk = ''
        zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos
      '';
      services.mesos.master.quorum = 2;

      services.marathon.enable = true;
      services.marathon.master = ''
        zk://zookeeper1:2181,zookeeper2:2181,zookeeper3:2181/mesos
      '';
      services.marathon.zookeeperHosts = [ "zookeeper1:2181" "zookeeper2:2181" "zookeeper3:2181" ];

      networking.firewall.allowedTCPPorts = [ 5050 8080 ];
    };
```

Is the script I am using to describe the server, and the following is what I am using for deployment.

``` bash
let
  vbox =
    { config, pkgs, ... }:
    { deployment.targetEnv = "virtualbox"; };
in
{
  zookeeper1 = vbox;
  zookeeper2 = vbox;
  zookeeper3 = vbox;
  mesos1 = vbox;
  mesos2 = vbox;
  mesos3 = vbox;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13925
