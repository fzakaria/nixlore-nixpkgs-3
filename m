From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Sun, 25 Nov 2018 01:24:24 +0000
Message-ID: <49809.rc236058019@nixpkgs.nixlore.dev>
In-Reply-To: <49809.rc236057991@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.rc236057991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r236058019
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

I guess yeah it got replaced by `"rspamd_proxy"`, but then it should be made backwards compatible in some way.
