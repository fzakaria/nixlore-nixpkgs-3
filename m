From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Wed, 11 Dec 2019 17:32:45 +0000
Message-ID: <75384.rc356735890@nixpkgs.nixlore.dev>
In-Reply-To: <75384.rc356631871@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.rc356631871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r356735890
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -94,6 +94,7 @@ in {
>        path = with pkgs; [ curl ];
>        preStart = ''
>          test -f '/run/unit/control.unit.sock' || rm -f '/run/unit/control.unit.sock'
> +        test -f '${cfg.stateDir}/conf.json'   || rm -f '${cfg.stateDir}/conf.json'

In `conf.json` last working configuration is stored.
At the `postStart` stage, the current configuration is loaded.
