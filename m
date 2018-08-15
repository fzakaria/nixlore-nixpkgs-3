From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Wed, 15 Aug 2018 00:17:25 +0000
Message-ID: <45045.rc210142525@nixpkgs.nixlore.dev>
In-Reply-To: <45045.patch.5bee539f1cac@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev> <45045.patch.5bee539f1cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#discussion_r210142525
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp-dlna/default.nix b/pkgs/development/libraries/gupnp-dlna/default.nix
> @@ -1,17 +1,29 @@
> [...]
> +
> +  postPatch = ''
> +    chmod +x tests/test-discoverer.sh.in
> +    patchShebangs tests/test-discoverer.sh.in
> +  '';
>  
>    meta = {
>      homepage = https://wiki.gnome.org/Projects/GUPnP/;

Same here for the license I think.
