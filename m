From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: add patch that fixes compilation under gcc8
Date: Fri, 18 May 2018 12:58:31 +0000
Message-ID: <40705.rc189259682@nixpkgs.nixlore.dev>
In-Reply-To: <40705.patch.c16d9ecb8b76@nixpkgs.nixlore.dev>
References: <40705@nixpkgs.nixlore.dev> <40705.patch.c16d9ecb8b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40705#discussion_r189259682
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -10,7 +10,14 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    ./debug-info-from-env.patch
> +    (fetchpatch {
> +      name = "0001-Ensure-that-packed-structs-follow-the-gcc-memory-lay.patch";
> +      url = http://git.openembedded.org/openembedded-core/plain/meta/recipes-devtools/elfutils/files/0001-Ensure-that-packed-structs-follow-the-gcc-memory-lay.patch?id=49aae1d75ff1c6a9643c30a8cc5776a2ffa83dd3;
> +      sha256 = "09y4x1yaqm84w7cy1sf57a6g8ah49b0349dsj2a81wy4flw8ih5j";
> +    })
> +    ];

Please dedent this.
