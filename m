From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Tue, 08 Dec 2020 22:28:02 +0000
Message-ID: <84189.rc538855517@nixpkgs.nixlore.dev>
In-Reply-To: <84189.patch.a8fd5086506f@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.patch.a8fd5086506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r538855517
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube/default.nix b/nixos/modules/services/web-apps/peertube/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      '';
> +
> +      readOnly = true;
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users = lib.optionalAttrs (cfg.user == name) {

Hmm is this a common pattern? To only create the user if it's the same name as the package?
