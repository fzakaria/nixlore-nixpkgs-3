From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 28 Aug 2020 13:46:55 +0000
Message-ID: <87268.rc479306675@nixpkgs.nixlore.dev>
In-Reply-To: <87268.rc423199652@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.rc423199652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r479306675
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -4,6 +4,10 @@ with lib;
>  
>  let
>  
> +configurationPrefix = optionalString (versionAtLeast config.system.stateVersion "20.09") "nixos-";
> +configurationDirectory = "/etc/${configurationPrefix}containers";
> +stateDirectory = "/var/lib/${configurationPrefix}containers";

I'm well-aware of that, but if you deploy a podman instance to an existing system you'll run into issues (as you already mentioned), that's why I brought this up :)
