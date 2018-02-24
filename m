From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: bring back and update plugins load patches
Date: Sat, 24 Feb 2018 08:46:36 +0000
Message-ID: <35447.c368212194@nixpkgs.nixlore.dev>
In-Reply-To: <35447@nixpkgs.nixlore.dev>
References: <35447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35447#issuecomment-368212194
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried:

```nix
       (pkgs.keepass.override {
          plugins = with pkgs; [
            keepass-keepassrpc
          ];
        })
```

and the build failed with the following error:

```
these derivations will be built:
  /nix/store/ig95qbl30lqdrgci9hqs842idgyyggdq-keepass-2.38.drv
  /nix/store/vnlli1nn61g57giql0z5ilxf7iyx16c0-staging.drv
these paths will be fetched (0.24 MiB download, 0.26 MiB unpacked):
  /nix/store/82fw1wqj109n8qv2fggnhqbqq287a302-keepassrpc-1.7.3.1
  /nix/store/pbs43gw4fkn4mz8ip1a97kdr7w526ysi-keepassrpc-1.7.3.1
copying path '/nix/store/82fw1wqj109n8qv2fggnhqbqq287a302-keepassrpc-1.7.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pbs43gw4fkn4mz8ip1a97kdr7w526ysi-keepassrpc-1.7.3.1' from 'https://cache.nixos.org'...
building '/nix/store/ig95qbl30lqdrgci9hqs842idgyyggdq-keepass-2.38.drv'...
unpacking sources
unpacking source archive /nix/store/5cxnr3yfmi23bl0w6mk7cfrmjawx5dr0-KeePass-2.38-Source.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1519461770 of file ./.attr-0
warning: file ./.attr-0 may be generated; SOURCE_DATE_EPOCH may be non-deterministic
patching sources
applying patch /nix/store/b3ri3isia4pgqjiqw919ssdhhrsmiryp-fix-paths.patch
patching file KeePass/Native/NativeMethods.Unix.cs
patching file KeePass/Util/ClipboardUtil.Unix.cs
patching file KeePassLib/Native/ClipboardU.cs
patching file KeePassLib/Utility/MonoWorkarounds.cs
patching file KeePass/Forms/MainForm.cs
patch: **** malformed patch at line 14:                         // of loaded plugins have been updated already)
builder for '/nix/store/ig95qbl30lqdrgci9hqs842idgyyggdq-keepass-2.38.drv' failed with exit code 2
cannot build derivation '/nix/store/vnlli1nn61g57giql0z5ilxf7iyx16c0-staging.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vnlli1nn61g57giql0z5ilxf7iyx16c0-staging.drv' failed
```
