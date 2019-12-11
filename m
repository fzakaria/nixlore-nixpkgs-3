From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Wed, 11 Dec 2019 14:33:37 +0000
Message-ID: <75384.rc356631871@nixpkgs.nixlore.dev>
In-Reply-To: <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r356631871
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -94,6 +94,7 @@ in {
>        path = with pkgs; [ curl ];
>        preStart = ''
>          test -f '/run/unit/control.unit.sock' || rm -f '/run/unit/control.unit.sock'
> +        test -f '${cfg.stateDir}/conf.json'   || rm -f '${cfg.stateDir}/conf.json'

This looks dangerous. What's written into `conf.json`? Why does it end in `${cfg.stateDir}` in first place, if we don't want it?
