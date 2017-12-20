From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 11:31:34 +0000
Message-ID: <32866.rc157999868@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157924734@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157924734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157999868
X-GitHub-Login: berce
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

If you really want.
My objection: Changing to `yelp_tools` (and back later) would need edits in several places (3 lines in 2 files). Keeping it as it is, would make the change a oneliner in `all-packages.nix`, so no need for anyone else to touch `orca/default.nix`.
