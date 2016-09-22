From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Thu, 22 Sep 2016 10:43:45 +0000
Message-ID: <18823.rc80015590@nixpkgs.nixlore.dev>
In-Reply-To: <18823.rc79934331@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.rc79934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r80015590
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

What's up with the quotes around attribute names? It should be `cfg.additionalCapabilities`, not `cfg . "additionalCapabilities"`.

The `or null` should not be necessary. The NixOS option system should ensure that `additionalCapabilities` is always defined. If that's not the case, there is an underlying problem that should be fixed, not hacked around.
