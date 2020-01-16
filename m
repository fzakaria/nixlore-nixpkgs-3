From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Thu, 16 Jan 2020 16:49:33 +0000
Message-ID: <77761.rc367532111@nixpkgs.nixlore.dev>
In-Reply-To: <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev> <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#discussion_r367532111
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,82 +1,37 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "synergy";
> -  version = "1.8.8";
> +  version = "1.11.0";
>  
> +  # FIXME: tags for versions usually begin with a v, however 1.11.0 is
> +  # missing this v, so temporarily remove it, however if they readd it
> +  # make sure to readd it here accordingly

I think this comment is unnecessary and will be noise for people searching for FIXME, since there’s nothing we can fix. For all we know there will be no more v tags going forward, and if it changes it’s trivial to find the new tag and update. It happens all over the place.
