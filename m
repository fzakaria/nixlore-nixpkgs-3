From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: Migrate to by-name
Date: Fri, 01 Jan 2027 19:29:40 +0000
Message-ID: <610247.rc5118486183@nixpkgs.nixlore.dev>
In-Reply-To: <610247.patch.5b874dcf1025@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.patch.5b874dcf1025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118486183
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101192940.tgLTz02-e8exj_AG8ov5soPCs8zoWm4yQEUj4wDQ2Jk@z>

> diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    };
> +  })
> +else if stdenv.hostPlatform.isx86_64 then
> +  pkgsCross.gnu32.callPackage ./package.nix { inherit hello-x86_32; }
> +else if stdenv.hostPlatform.isAarch64 then
> +  pkgsCross.armv7l-hf-multiplatform.callPackage ./package.nix { inherit hello-x86_32; }
> +else if stdenv.hostPlatform.isRiscV64 then
> +  pkgsCross.riscv32.callPackage ./package.nix { inherit hello-x86_32; }

I *think* I remember reading in PRs to other derivations that pulling in `pkgsCross` like this massively increases evaluation time for everyone. Maybe better to just drop this handling and let the user use `pkgsCross.<whateverExampleWorksForTheirPlatform>.box86`…
