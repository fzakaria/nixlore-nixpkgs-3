From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 28 Aug 2020 13:39:22 +0000
Message-ID: <87268.rc479299411@nixpkgs.nixlore.dev>
In-Reply-To: <87268.rc423199652@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.rc423199652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r479299411
X-GitHub-Login: edolstra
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

When you upgrade, you generally don't change `stateVersion`. So existing installations that upgrade to 20.09 would continue to use `/var/lib/containers` and they wouldn't break (unless you use podman or other tools).
