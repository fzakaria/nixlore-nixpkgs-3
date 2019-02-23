From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sat, 23 Feb 2019 13:57:06 +0000
Message-ID: <56199.c466652232@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-466652232
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why `mesa_noglu.stubs` is within the derivation? It causes `overrideAttrs` to fail since `self` always references the old derivation. Doing `grep -nr '\.stubs` show that `mesa_noglu.stubs` is only used in the declaration of `libGL` in `all-packages.nix`.

```nix
self: super:

{
  mesa_noglu = (super.mesa_noglu.override {
    galliumDrivers = [ "virgl" "svga" "i915" "iris" "r300" "r600" "radeonsi" "nouveau" ];
  }).overrideAttrs (oldAttrs: {
    inherit (oldAttrs) pname;
    version = "19.1.0-devel";

    src = builtins.fetchGit {
      url = "https://gitlab.freedesktop.org/mesa/mesa.git";
      rev = "2bd08b8b9de9b10ecad5b808f56af2aa1bb8e007";
    };
  });
}
```

Done at #56261.
