From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Mon, 05 Mar 2018 20:35:25 +0000
Message-ID: <36338.rc172319981@nixpkgs.nixlore.dev>
In-Reply-To: <36338.rc172204506@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev> <36338.rc172204506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#discussion_r172319981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -121,6 +120,19 @@ in {
>          ReadWritePaths = "${cfg.configDir}";
>          PrivateTmp = true;
>        };
> +      restartTriggers = [
> +        configFile

Actually, thinking about it, shouldn't this be unnecessary becasue `configFile` is mentioned in `preStart`?
