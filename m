From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:31:28 +0000
Message-ID: <49228.rc228766304@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766304
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +      interval = mkOption {
> +        type = types.str;
> +        default = "1h";
> +        description = "How often to check the feeds, in systemd interval format";
> +      };
> +
> +      configuration = mkOption {

I think it's more common to use the option name `config` for this.
