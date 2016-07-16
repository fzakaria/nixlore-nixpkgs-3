From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Haskell] Handle custom setup dependencies
Date: Sat, 16 Jul 2016 12:57:37 +0000
Message-ID: <16998.c233129179@nixpkgs.nixlore.dev>
In-Reply-To: <16998@nixpkgs.nixlore.dev>
References: <16998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16998#issuecomment-233129179
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our Haskell builder does not support non-Haskell setup dependencies simply because Cabal does not: the [`PackageDescription`](http://hackage.haskell.org/package/Cabal-1.24.0.0/docs/Distribution-PackageDescription.html#t:PackageDescription) type uses `BuildInfo` to specify dependencies for libraries, executables, tests, and benchmarks, but the setup script gets to use the restricted `SetupBuildInfo` type, which lacks entries for anything other than Haskell dependencies. So arguably setup scripts that have system dependencies other than  those imported implicitly through other Haskell libraries are unsupported by the Haskell ecosystem. I'm not sure what exactly `gi-cairo` is doing here, but it looks a little like they shouldn't be doing it.

Anyway, you can work around this issue temporarily by adding the following override to `configuration-common.nix` 

```
  gi-cairo = overrideCabal super.gi-cairo (drv: {
    preCompileBuildDriver = ''
      PKG_CONFIG_PATH+=":${pkgs.cairo}/lib/pkgconfig"
      setupCompileFlags+=" $(pkg-config --libs cairo-gobject)"
      '';
  });
```

or by adding those attributes directly into your local build expression.
