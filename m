From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Mon, 20 Jan 2020 23:28:43 +0000
Message-ID: <78038.rc368757050@nixpkgs.nixlore.dev>
In-Reply-To: <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r368757050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,63 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      postStart =
> +        let
> +          bindAddr = (ba: if lib.hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}")(toString cfg.http);
> +        in
> +        lib.mkBefore ''
> +          until ${pkgs.curl.bin}/bin/curl -s -o /dev/null http://${bindAddr}/ping; do

Use `lib.getBin pkgs.curl` instead, this protects against potential future output changes
