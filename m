From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Wed, 15 Aug 2018 09:03:41 +0000
Message-ID: <44340.rc210210374@nixpkgs.nixlore.dev>
In-Reply-To: <44340.r146375806@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.r146375806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r210210374
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/curator.nix b/nixos/modules/services/search/curator.nix
> @@ -0,0 +1,94 @@
> [...]
> +    hosts = mkOption {
> +      description = "a list of elasticsearch hosts to connect to";
> +      type = types.listOf types.str;
> +      default = ["localhost"];
> +    };
> +    port = mkOption {
> +      description = "the port that elasticsearch is listening on";
> +      type = types.int

You're missing a semicolon here.
