From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Sun, 25 Nov 2018 01:22:24 +0000
Message-ID: <49809.rc236057991@nixpkgs.nixlore.dev>
In-Reply-To: <49809.patch.e01605be1539@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.patch.e01605be1539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r236057991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -58,7 +59,7 @@ let
>        };
>        type = mkOption {
>          type = types.nullOr (types.enum [
> -          "normal" "controller" "fuzzy_storage" "proxy" "lua"

Why was `"proxy"` removed? This broke https://gitlab.com/simple-nixos-mailserver/nixos-mailserver

https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/blob/c2ca4d1bb05a5c3886b433dc10b2c4d55bfa1f29/mail-server/rspamd.nix#L45
