From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bareos (15.2.1): assorted build issues?
Date: Wed, 01 Jun 2016 23:52:50 +0000
Message-ID: <15913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15913
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

 The 'out of the box' build for bareos appears to be non-functional.  This may very well be because I've not set it up correctly but I've not seen any docs so I'm fighting in the dark:
- Binaries that access the storage layer (eg: bareos-sd, bscan, bls, bextract et al):

```
[root@hyper:/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/bin]# ldd bareos-sd bls bscan bextract | grep 'not found'
    libbareossd-15.2.1.so => not found
    libbareossd-15.2.1.so => not found
    libbareossd-15.2.1.so => not found
    libbareossd-15.2.1.so => not found
```

The symlink for libbareossd.so goes nowhere:

```
[root@hyper:/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1]# ls -al  lib/libbareossd.so
lrwxrwxrwx 1 root root 21 Dec 31  1969 lib/libbareossd.so -> libbareossd-15.2.1.so

[root@hyper:/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1]# find . -name libbareossd-15.2.1.so

```
- Scripts and configuration refer to $out/sbin:

```
[root@hyper:/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1]# grep sbin */*/* 2>/dev/null
etc/bareos/bareos_config:   Install system binaries:      /nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin
etc/bareos/bareos-config-lib.sh:DBCHECK="/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin/bareos-dbcheck -B -c ${CFG_DIR}"
etc/bareos/bareos-ctl-dir:BACDIRBIN=/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin
etc/bareos/bareos-ctl-fd:BACFDBIN=/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin
etc/bareos/bareos-ctl-sd:BACSDBIN=/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin
etc/bareos/bareos-dir.conf:    File = "/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin"
etc/bareos/bconsole:  if [ x$cwd = x/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin ] ; then
etc/bareos/bconsole:if [ x/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin = x/etc/bareos ]; then
etc/bareos/bconsole:if [ x/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin = x/etc ]; then
etc/bareos/bconsole:   /nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin/bconsole -c $1.conf
etc/bareos/bconsole:   /nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin/bconsole -c /etc/bareos/bconsole.conf
etc/bareos/make_catalog_backup.pl:my $dir_conf='/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1/sbin/bareos-dbcheck -B -c /etc/bareos/bareos-dir.conf';
```

and $out/sbin doesn't exist:

```
[root@hyper:/nix/store/9q6f4hdg75sy7z9m1wh121mlnpc5daq3-bareos-15.2.1]# ls -la sbin
ls: cannot access 'sbin': No such file or directory
```
### Steps to reproduce

add bareos to environment.systemPackages, nixos-rebuild switch
## Technical details
- System: 16.09.git.d82b15d (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs "16.03.858.b8d7324"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15913
