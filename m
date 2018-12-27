From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Thu, 27 Dec 2018 17:06:10 +0000
Message-ID: <52096.rc244191023@nixpkgs.nixlore.dev>
In-Reply-To: <52096.patch.f2730d881b18@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev> <52096.patch.f2730d881b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#discussion_r244191023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
> @@ -0,0 +1,43 @@
> [...]
> +        allowing users to use any mail/calendar client with an Exchange server.
> +      '';
> +
> +      package = mkOption {
> +        default = pkgs.davmail;
> +        type = types.package;
> +        defaultText = "pkgs.davmail";
> +        description = "Which davmail package to use.";

If there's no alternate package for davmail or any other good reason, I prefer not to have such a package option, see https://github.com/NixOS/nixpkgs/issues/50476
