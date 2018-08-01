From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Wed, 01 Aug 2018 05:44:10 +0000
Message-ID: <44183.c409456207@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409456207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose affected people can work around it on never systems via:
```nix
let # just fix higlighting
nixpkgs.config.packageOverrides = super: {
  mesa_drivers = (super.mesa_drivers.overrideAttrs (attrs: rec {
    version = "18.0.5";
    name = "mesa-noglu-${version}";
    src =  fetchurl {
      url = "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz";
      sha256 = "5187bba8d72aea78f2062d134ec6079a508e8216062dce9ec9048b5eb2c4fc6b";
    };
    passthru = attrs.passthru // { inherit version; };
  })).drivers;
};
```
(assuming 18.0.5 isn't worse than 18.0.3 in this respect).  This should rebuild only the drivers and nothing else in the system.
