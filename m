From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mautrix: unify bridge modules
Date: Mon, 14 Dec 2026 07:53:14 +0000
Message-ID: <581772.rc4909777103@nixpkgs.nixlore.dev>
In-Reply-To: <581772.rc4898536294@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.rc4898536294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4909777103
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214075314.RCr_6xVlmKwCT1HFRo70G6uKD0-gKFznQbo0uyYD3yk@z>

> diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
> @@ -0,0 +1,64 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  common = import ./common.nix { inherit lib pkgs; };
> +in
> +common.mkBridge {

Good point, done: each bridge module is now a plain module that imports mkBridge, so it's clear where to add bridge-specific options or config.
I updated mautrix.md to match.
