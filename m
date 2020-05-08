From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 08 May 2020 14:55:34 +0000
Message-ID: <87268.rc422190973@nixpkgs.nixlore.dev>
In-Reply-To: <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r422190973
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -4,6 +4,13 @@ with lib;
> [...]
>  let
>  
> +  configurationEtc = if versionAtLeast config.system.stateVersion "20.09" then "nixos-containers" else "containers";
> +  configurationDirectory = "/etc/${configurationEtc}";
> +  stateDirectory = (
> +    if versionAtLeast config.system.stateVersion "20.09" then "/var/lib/nixos-containers"
> +    else "/var/lib/containers"
> +  );

Maybe something like this would work?

```suggestion
configurationPrefix = optionalString (versionAtLeast config.system.stateVersion "20.09") "nixos-";
configurationDirectory = "/etc/${configurationPrefix}containers";
stateDirectory = "/var/lib/${configurationPrefix}containers";
```

Though I guess it's less explicit. Just something I thought of while looking at this.
