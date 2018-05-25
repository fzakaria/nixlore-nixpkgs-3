From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.hlibsass` is unusable
Date: Fri, 25 May 2018 08:56:35 +0000
Message-ID: <38253.c391988277@nixpkgs.nixlore.dev>
In-Reply-To: <38253@nixpkgs.nixlore.dev>
References: <38253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38253#issuecomment-391988277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the last time upstream hlibsass was lagging behind. This time, upstream is already fixed but since we base our Haskell packages on LTS Haskell, the update did not come here yet.

The proper temporary solution would be creating a downgraded copy of the `libsass` package, `libsass_0_4_3`, and then adding the following to `pkgs/development/haskell-modules/configuration-common.nix`:

```nix
  hlibsass = super.hlibsass.override {
    libsass = pkgs.libsass_0_4_3;
  };
```

Or inline:

```nix
  # hlibsass 0.1.6 requires libsass 3.4
  hlibsass = dontCheck (super.hlibsass.override {
    libsass = pkgs.libsass.overrideAttrs (attrs: rec {
      name = "libsass-${version}";
      version = "3.4.9";
      src = pkgs.fetchurl {
        url = "https://github.com/sass/libsass/archive/${version}.tar.gz";
        sha256 = "0f4mj91zzdzah7fxkdg3dnrimk9ip7czl4g26f32zgifz1nrqgjs";
      };
      patchPhase = ''
        export LIBSASS_VERSION=${version}
      '';
    });
  });

```

----

Interestingly, we also have `hlibsass_0_1_7_0` package but it is not listed in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`, no idea where that comes from. cc @peti

Even weirder, `haskellPackages.hlibsass` builds for me now, even though it is still 3.5.4 and 0.1.6.1.
