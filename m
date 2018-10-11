From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certificates do not work inside Docker image inside nix-shell
Date: Thu, 11 Oct 2018 13:46:08 +0000
Message-ID: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have an image based on https://github.com/LnL7/nix-docker. 

Script named `testme`, which does work on NixOS, but not inside a Docker image(!) even though it is "pure".

```
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=./nixpkgs --pure -i sh -p wget
wget https://curl.haxx.se/ca/cacert.pem
```
When .nixpkgs is pointing at commit 42725274ef0855ff28bf01cffc7953326ca58e5c (probably not relevant). 

```
$ ./testme
--2018-10-11 13:29:39--  https://curl.haxx.se/ca/cacert.pem
Resolving curl.haxx.se (curl.haxx.se)... 151.101.2.49, 151.101.66.49, 151.101.130.49, ...
Connecting to curl.haxx.se (curl.haxx.se)|151.101.2.49|:443... connected.
ERROR: cannot verify curl.haxx.se's certificate, issued by 'CN=GlobalSign CloudSSL CA - SHA256 - G3,O=GlobalSign nv-sa,C=BE':
  Unable to locally verify the issuer's authority.
To connect to curl.haxx.se insecurely, use `--no-check-certificate'
```

Expected output: 

`cacert.pem` should have been downloaded

## Technical details

```
these derivations will be built:
  /nix/store/8acv739qqabsvgzaczhbggg4az6aivqi-nix-info.drv
building '/nix/store/8acv739qqabsvgzaczhbggg4az6aivqi-nix-info.drv'...
unpacking sources
unpacking source archive /nix/store/wqkmmn6jqpbx348c8h85f2hm4m0rk92k-info.sh
source root is nix-info
/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh: line 13: [: : integer expression expected
patching sources
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4g4vyiy1qc26x2zapllkphlg9yc60g6-nix-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4g4vyiy1qc26x2zapllkphlg9yc60g6-nix-info/bin 
patching script interpreter paths in /nix/store/z4g4vyiy1qc26x2zapllkphlg9yc60g6-nix-info
checking for references to /tmp/nix-build-nix-info.drv-0 in /nix/store/z4g4vyiy1qc26x2zapllkphlg9yc60g6-nix-info...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - nixpkgs: `/nix/store/ml2yq4cj4n234bp7srawm674b93sak4i-nixpkgs-unstable-2018-09-21`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48211
