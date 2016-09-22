From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Thu, 22 Sep 2016 12:07:43 +0000
Message-ID: <18823.rc80025908@nixpkgs.nixlore.dev>
In-Reply-To: <18823.rc79934331@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.rc79934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r80025908
X-GitHub-Login: edolstra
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

Commit b9df84cd4f6b70bdfa395a91dbf3d712adc7e18d gets rid of the need for the `or null`. You'll need to add `additionalCapabilities` to `dummyConfig` though.
