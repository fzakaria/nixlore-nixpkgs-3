From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 19:38:42 +0000
Message-ID: <610247.rc5118523531@nixpkgs.nixlore.dev>
In-Reply-To: <610247.rc5118486183@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.rc5118486183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118523531
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101193842.CRZKqBiQ_Dj7eqL7-tDsyuTZgEd7jbhkdCH1m6hmKYM@z>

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

done
