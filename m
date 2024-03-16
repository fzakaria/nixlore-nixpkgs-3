From: "Bl4Cc4t" <Bl4Cc4t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox and Linux Kernel can't compile with ccache
Date: Sat, 16 Mar 2024 21:32:24 +0000
Message-ID: <73029.c2002141147@nixpkgs.nixlore.dev>
In-Reply-To: <73029@nixpkgs.nixlore.dev>
References: <73029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73029#issuecomment-2002141147
X-GitHub-Login: Bl4Cc4t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like #220204 is the PR that would (partially) fix this issue.

With the help of https://github.com/nodejs/node/issues/44357#issuecomment-1230010957, I was able to crosscompile `node_18` for `armv6l` using the following workaround:
```nix
let
    inherit (pkgs) buildPackages;
in rec {
    nixpkgs.overlays = [
        (final: prev: {
            # https://discourse.nixos.org/t/nixos-on-raspberry-pi-zero-w/38018
            llvmPackages = prev.llvmPackages_14;
            cmake = prev.cmake.overrideAttrs (old: {
                env.NIX_CFLAGS_COMPILE = "-latomic";
            });
            # https://github.com/NixOS/nixpkgs/pull/220204
            nodejs_18 = buildPackages.pkgsi686Linux.callPackage "${toString pkgs.path}/pkgs/development/web/nodejs/v18.nix" {};
        })
        (final: prev: {
            # https://github.com/nodejs/node/issues/44357#issuecomment-1230010957
            nodejs_18 = prev.nodejs_18.overrideAttrs (old: {
                env.NIX_CFLAGS_COMPILE = "-march=armv6k -mfpu=vfpv2";
                env.NIX_CXXFLAGS_COMPILE = "-march=armv6k -mfpu=vfpv2";
            });
        })
    ];
```

This here might also work, although I haven't tested that: https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063570579
