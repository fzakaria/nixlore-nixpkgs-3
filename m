From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:23:46 +0000
Message-ID: <32866.rc157924734@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157924734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16247,6 +16247,10 @@ with pkgs;
>  
>    opera = callPackage ../applications/networking/browsers/opera {};
>  
> +  orca = python3Packages.callPackage ../applications/misc/orca {
> +    yelp-tools = gnome3.yelp_tools;

Could you use `inherit (gnome3) yelp_tools` and use the name with the underscore in the derivation? https://github.com/NixOS/nixpkgs/issues/32804 will convert it to dash soon and this would then become repetitive.
