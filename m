From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 19:17:24 +0000
Message-ID: <28749.rc136164244@nixpkgs.nixlore.dev>
In-Reply-To: <28749.rc136085423@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev> <28749.rc136085423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#discussion_r136164244
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -183,6 +177,9 @@ in {
>          locations."= /index.php".extraConfig = ''
>            fastcgi_pass unix:${phpSocket};
>          '';
> +        # locations."= /mailtest.php".extraConfig = ''
> +          # fastcgi_pass unix:${phpSocket};
> +        # '';

Indeed, interactive rebase gone wrong. 😆 Fixed now.
