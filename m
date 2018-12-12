From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 13:29:43 +0000
Message-ID: <51871.rc241013268@nixpkgs.nixlore.dev>
In-Reply-To: <51871.rc240982843@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.rc240982843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241013268
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KaizIqbal";
> +    repo = "Bibata_Cursor";
> +    rev = "v${version}";
> +    sha256 = "14gvpjp4gv0m59qr8wls7xs5yjx5llldyzack5kg5cg2mzk2nsml";
> +  };
> +
> +  shellHook = ''

Why would this be needed only when entering a `nix-shell` environment and not during the build? Also aliasing commands users may expect to work in `nix-shell` doesn't seem very nice.
