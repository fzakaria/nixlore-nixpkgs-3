From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:32:47 +0000
Message-ID: <49228.rc228766338@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766338
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.rss2email;
> +        defaultText = "pkgs.rss2email";
> +        description = "The rss2email package to use.";
> +      };

Is there a need to have this configurable? Is there an alternate package? If not, it's best to not provide this option because nobody will use it. And in any case, overlays can still change the value used by this module.
