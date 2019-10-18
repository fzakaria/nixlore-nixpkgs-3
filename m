From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 18 Oct 2019 00:58:21 +0000
Message-ID: <68327.rc336284892@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r303620211@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r303620211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r336284892
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +        <command>moin</command> command under the moin user (to avoid file ownership
> +        issues) and with the right configuration directory passed to it.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = flip map (attrNames cfg.wikis) (wname:

`flip map` -> `forEach`, see https://github.com/NixOS/nixpkgs/pull/64723 :sunglasses:
