From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Mon, 11 May 2020 17:25:24 +0000
Message-ID: <87268.rc423199652@nixpkgs.nixlore.dev>
In-Reply-To: <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r423199652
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

Hmm, but since we're not supposed to bump the state-version on a system-update, wouldn't this break 20.03 installations when upgrading to 20.09 if there are existing nixos-containers? To fix this, I'd suggest to raise a warning if `/var/lib/containers` is used.
