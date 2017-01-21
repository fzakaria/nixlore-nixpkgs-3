From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Sat, 21 Jan 2017 20:51:02 +0000
Message-ID: <21993.c274287469@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-274287469
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try putting the following in `nixpkgs/pkgs/development/haskell-modules/configuration-common.nix`:

```
  gi-pangocairo = overrideCabal (super.gi-pangocairo.overrideScope (self: super: {
    haskell-gi = super.haskell-gi_0_20;
    haskell-gi-base = super.haskell-gi-base_0_20;
    gi-gobject = super.gi-gobject_2_0_11;
  })) (old: with pkgs; {
    libraryPkgconfigDepends = [ pango.dev cairo gobjectIntrospection ];
    preConfigure = ''export HASKELL_GI_GIR_SEARCH_PATH=${pango.dev}/share/gir-1.0'';
    preCompileBuildDriver = ''
      PKG_CONFIG_PATH+=":${pango.dev}/lib/pkgconfig:${cairo}/lib/pkgconfig"
      setupCompileFlags+=" $(pkg-config --libs pangocairo cairo-gobject)"
    '';
  });
```

It builds but I never tested that it works. There is probably a better way to do the pkgconfig/gir search path thing.
