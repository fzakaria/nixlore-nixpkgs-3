From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Mon, 23 Dec 2019 10:28:04 +0000
Message-ID: <50329.c568434161@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-568434161
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thongpv3, here is the content of the overriden glibc
```nix
let
nixpkgs = import <nixpkgs> {
   overlays = [ (final: prev: {
     glibc = prev.glibc.overrideAttrs (old: {
        name = "my-patched-glibc-${old.version}";
        patches = [
          #https://patches-gcc.linaro.org/patch/21643/raw/
          ./malloc-Fix-missing-accounting-of-top-chunk-in-malloc_info-BZ-24026.diff
        ];
    });
  })];
};
in nixpkgs
```
