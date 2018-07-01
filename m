From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package doesn't install properly if it has internal libraries
Date: Sun, 01 Jul 2018 12:49:16 +0000
Message-ID: <32631.c401604667@nixpkgs.nixlore.dev>
In-Reply-To: <32631@nixpkgs.nixlore.dev>
References: <32631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32631#issuecomment-401604667
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mat8913 @peti I'm actually still getting this as well, using NixOS 18.03 (`unstable` channel) with Haskell packages from nixpkgs master.

```
building '/nix/store/i6m65ln59lx4gm20pqcb4gvjx7sq3q37-cabal-helper-0.8.0.2.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/i2d6l6w99qlwhz6gbz4hxl4d9238drfj-ghc-8.2.2.
cp: missing destination file operand after '/tmp/nix-build-cabal-helper-0.8.0.2.drv-0/setup-package.conf.d/'
Try 'cp --help' for more information.
builder for '/nix/store/i6m65ln59lx4gm20pqcb4gvjx7sq3q37-cabal-helper-0.8.0.2.drv' failed with exit code 1
```

fwiw this `drv` contains these `cp` instances:
```
cp -f \"$p/lib/ghc-8.2.2/package.conf.d/\"*.conf $setupPackageConfDir
cp -f \"$p/lib/ghc-8.2.2/package.conf.d/\"*.conf $packageConfDir
```

So it seems like `$packageConfDir` and/or `$setupPackageConfDir` are unset?
