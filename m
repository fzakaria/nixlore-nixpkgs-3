From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $time or $SOURCE_DATE_EPOCH is not set in a docker context
Date: Fri, 12 Oct 2018 14:31:31 +0000
Message-ID: <48271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48271
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$time` or `$SOURCE_DATE_EPOCH` is not set in a docker context. 

See the following output (of the command to get system information):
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

```
 # Update $SOURCE_DATE_EPOCH if the most recent file we found is newer.
    if [ "$time" -gt "$SOURCE_DATE_EPOCH" ]; then
```

https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh#L13

The expected result is that the `: line 13: [: : integer expression expected` is not displayed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48271
