From: "andrewrynhard" <andrewrynhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: http-parser fails to build
Date: Thu, 14 Jan 2016 15:48:45 +0000
Message-ID: <12390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12390
X-GitHub-Login: andrewrynhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build libgit2 (which depends on http-parser) with nix 1.10 on the unstable channel but get the following error:

```
these derivations will be built:
  /nix/store/9abp4x4sf7yk9bs1hfyzpbfsfmnpfpc7-http-parser-2.5.0.drv
  /nix/store/0lql19kd61bycm94hriws1gwpnk8377q-libgit2-0.23.2.drv
building path(s) ‘/nix/store/0bhz8v3lahf0vkckfqqjw0zbscfmv6k3-http-parser-2.5.0’
unpacking sources
unpacking source archive /nix/store/pzrd7hdkhsyn8i0glnkchmp6k0n36gbn-v2.5.0.tar.gz
source root is http-parser-2.5.0
patching sources
applying patch /nix/store/x3rg29m48h5lkn200mysqz3kr8vq7rz8-build-shared.patch
patching file http_parser.gyp
configuring
No receipt for 'com.apple.pkg.CLTools_Executables' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLILeo' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLI' found at '/'.

gyp: No Xcode or CLT version detected!
builder for ‘/nix/store/9abp4x4sf7yk9bs1hfyzpbfsfmnpfpc7-http-parser-2.5.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0lql19kd61bycm94hriws1gwpnk8377q-libgit2-0.23.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0lql19kd61bycm94hriws1gwpnk8377q-libgit2-0.23.2.drv’ failed
/Users/user/.nix-profile/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12390
