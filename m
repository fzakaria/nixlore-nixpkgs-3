From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 13:32:45 +0000
Message-ID: <80931.rc391622230@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc390603821@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc390603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391622230
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,62 @@
> [...]
> +    bindPort = mkOption {
> +      type = types.int;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.lines;

> Just `bind = ":53 -no-rule -group example"` should be fine

OK. Although it looks a little ugly.
