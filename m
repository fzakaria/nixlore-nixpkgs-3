From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Mon, 05 Mar 2018 14:08:29 +0000
Message-ID: <36338.rc172197016@nixpkgs.nixlore.dev>
In-Reply-To: <36338.patch.4ce57cef2aa9@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev> <36338.patch.4ce57cef2aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#discussion_r172197016
X-GitHub-Login: Mic92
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
> +      ];
> +      path = [
> +        "/run/wrappers"

Can you mention `ping` here?
