From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Sat, 12 Oct 2019 02:19:46 +0000
Message-ID: <70983.rc334216156@nixpkgs.nixlore.dev>
In-Reply-To: <70983.patch.d00559ebb84a@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev> <70983.patch.d00559ebb84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#discussion_r334216156
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8040,21 +8040,28 @@ in
>      else
>        openjdk11.override { headless = true; };
>  
> +  /* boot jdk needed for 13 */
> +  openjdk13bootjdk = callPackage ../development/compilers/openjdk/12.nix {

I would rather use a naming convention that is consistent with the rest of the bootstrap JDKs. Also, we should probably use a headless build for the bootstrap, unless that doesn't work.
