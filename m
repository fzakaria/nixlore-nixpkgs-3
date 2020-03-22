From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Sun, 22 Mar 2020 18:02:38 +0000
Message-ID: <83132.rc396122980@nixpkgs.nixlore.dev>
In-Reply-To: <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
References: <83132@nixpkgs.nixlore.dev> <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83132#discussion_r396122980
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = defaultUser;
> +        description = ''
> +          Webhook will be run under this group (group will be created if it doesn't exist. This can be your group name).
> +        '';
> +      };
> +      hotreload = mkOption {

This will not happen because the configuration file only resides in the nix store.
You could put the file in `/etc` and make this module write it too, perhaps unless `hooks == []` to allow a user-maintained mutable file.
