From: "norbusan" <norbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use texlive.info snapshot
Date: Wed, 27 Nov 2019 09:06:52 +0000
Message-ID: <74305.rc351164172@nixpkgs.nixlore.dev>
In-Reply-To: <74305.patch.d6fdab57cf5e@nixpkgs.nixlore.dev>
References: <74305@nixpkgs.nixlore.dev> <74305.patch.d6fdab57cf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74305#discussion_r351164172
X-GitHub-Login: norbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -100,11 +100,15 @@ let
> [...]
>  
> -      # Upstream refuses to distribute stable tarballs,
> -      # so we host snapshots on IPFS or on our own servers.
> -      # Common packages should get served from the binary cache anyway.
> -      # See discussions, e.g. https://github.com/NixOS/nixpkgs/issues/24683
> +      # The official tarballs for the current release are constantly receiving
> +      # updates, so we can't use those directly. More stable (but less
> +      # official) hosted snapshots need to be used instead. Ideally, for the

I wouldn't say necessarily "less official" ;-) We don't host them on tug.org because the server is not strong enough, and as Karl and me are the "release managers", it as as much official as it can be.
