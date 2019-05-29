From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient fails to build due to a comment in a multi-line command
Date: Wed, 29 May 2019 13:11:06 +0000
Message-ID: <62216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62216
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `ddclient` on nixpkgs master fails with the error:

```
[...]
configuring
/nix/store/f0rda5z44drinxg2b2iyx0qdrw32b02q-builder.sh: line 19: --replace: command not found
note: keeping build directory '/tmp/nix-build-perl5.28.2-ddclient-3.9.0.drv-3'
builder for '/nix/store/9fzb76zh997rr8m9w7rr8zh6py63ihh8-perl5.28.2-ddclient-3.9.0.drv' failed with exit code 127
error: build of '/nix/store/9fzb76zh997rr8m9w7rr8zh6py63ihh8-perl5.28.2-ddclient-3.9.0.drv' failed
```

The problem seems to be comment in a multi-line command in `preConfigure` phase introduced in PR https://github.com/NixOS/nixpkgs/pull/62068:
``` nix
  preConfigure = ''
    touch Makefile.PL
    substituteInPlace ddclient \
      --replace 'in the output of ifconfig' 'in the output of ip addr show' \
      --replace 'ifconfig -a'               '${iproute}/sbin/ip addr show' \
      --replace 'ifconfig $arg'             '${iproute}/sbin/ip addr show $arg' \
   # Until we get the patchShebangs fixed (issue #55786) we need to patch this manually
      --replace '/usr/bin/perl'		    '${perl}/bin/perl'
  '';
```

cc @mmahut @aanderse 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.4, NixOS, 19.09pre180832.c7bcd4277cc (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre181008.eccb90a2d99"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62216
