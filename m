From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Wed, 07 Aug 2019 18:01:35 +0000
Message-ID: <63541.rc311688665@nixpkgs.nixlore.dev>
In-Reply-To: <63541.rc304796541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev> <63541.rc304796541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#discussion_r311688665
X-GitHub-Login: jameysharp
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

In order: The absence of these targets should break exactly those services which this new option is meant to disable; and leaving them out doesn't have anything to do with closure size, since they're shipped in systemd's `examples/` directory regardless. Does that help?
