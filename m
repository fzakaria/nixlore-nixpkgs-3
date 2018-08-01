From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Wed, 01 Aug 2018 15:39:36 +0000
Message-ID: <44183.c409619598@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409619598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using mesa 18.0.5 works great with the latest kernel, but @vcunat 's solution needed a few tweaks to work in my global configuration. Put this into `nixpkgs.config` if you already have it defined:
```
packageOverrides = super: with pkgs; rec {
    mesa_drivers = (super.mesa_drivers.overrideAttrs (attrs: rec {
        version = "18.0.5";
        name = "mesa-noglu-${version}";
        passthru = attrs.passthru // { inherit version; };

        src =  fetchurl {
            url = "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz";
            sha256 = "5187bba8d72aea78f2062d134ec6079a508e8216062dce9ec9048b5eb2c4fc6b";
        };
    })).drivers;
};
```
