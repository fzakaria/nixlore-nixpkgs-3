From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Thu, 18 Jul 2019 08:32:51 +0000
Message-ID: <63541.rc304796541@nixpkgs.nixlore.dev>
In-Reply-To: <63541.patch.66a9d2023902@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev> <63541.patch.66a9d2023902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#discussion_r304796541
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -8,6 +8,12 @@ let
>  
>    cfg = config.networking;
>  
> +  upstreamNetworkUnits = [
> +    "network.target"
> +    "network-pre.target"
> +    "network-online.target"

Would the absent of these targets not break many services? Since there are just text files do we really gain a lot by leaving them out?
