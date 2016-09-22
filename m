From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Thu, 22 Sep 2016 06:25:51 +0000
Message-ID: <18823.rc79981200@nixpkgs.nixlore.dev>
In-Reply-To: <18823.rc79934331@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.rc79934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r79981200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -134,6 +134,9 @@ let
>          --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
>          --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
>          --setenv PATH="$PATH" \
> +        ${if cfg . "additionalCapabilities" or null != null then
> +          ''--capability="${concatStringsSep " " cfg . "additionalCapabilities"}"'' else ""

Looks like I am not well introduced in the weird part of nix.
