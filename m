From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Sun, 25 Nov 2018 03:38:38 +0000
Message-ID: <49809.rc236059737@nixpkgs.nixlore.dev>
In-Reply-To: <49809.rc236057991@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.rc236057991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r236059737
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

@griff Since after the fix a configuration with the old value still works with the new nixpkgs, it's still compatible. Pretty sure it doesn't need a release note.
