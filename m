From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: init at 20170616
Date: Tue, 04 Jul 2017 16:47:07 +0000
Message-ID: <27115.rc125509159@nixpkgs.nixlore.dev>
In-Reply-To: <27115.patch.725cd30a2e44@nixpkgs.nixlore.dev>
References: <27115@nixpkgs.nixlore.dev> <27115.patch.725cd30a2e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27115#discussion_r125509159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +
> +    dontBuild = true;
> +
> +    installPhase = ''
> +        install -dm 755 $out/share/icons
> +        cp -dr --no-preserve='ownership' Papirus{,-Dark,-Light} $out/share/icons/
> +        cp -dr --no-preserve='ownership' ePapirus $out/share/icons/

ownership always ends up root in nix store.
