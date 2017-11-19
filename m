From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Sun, 19 Nov 2017 17:21:11 +0000
Message-ID: <29401.rc151871130@nixpkgs.nixlore.dev>
In-Reply-To: <29401.rc151870365@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev> <29401.rc151870365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#discussion_r151871130
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -306,7 +307,7 @@ in
>            description = "Additional environment variables needed by the display manager.";
>          };
>  
> -        logsXsession = mkOption {
> +        logToFile = mkOption {

That isn't a simple rename of `logsXsession` because of the logic bug.
That is something you need to take care of concering backwards compatibilty.

If `logsXsession` is `true`, `logToFile` needs to be `false` and vice versa to preserve the current behaviour.
