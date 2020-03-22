From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Sun, 22 Mar 2020 18:10:04 +0000
Message-ID: <83132.rc396123758@nixpkgs.nixlore.dev>
In-Reply-To: <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
References: <83132@nixpkgs.nixlore.dev> <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83132#discussion_r396123758
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.webhook;
> +  defaultUser = "webhook";
> +
> +  hooks-file = pkgs.writeText "webhook-config" (

The naming convention for variables, option names and possibly other things is `camelCase`. Package names are a notable exception.
Could you also rename the options to camel case?
