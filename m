From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: warn about deprecated activation scripts
Date: Sun, 27 Dec 2026 10:56:58 +0000
Message-ID: <557322.rc5065884022@nixpkgs.nixlore.dev>
In-Reply-To: <557322.patch.034c17d40480@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev> <557322.patch.034c17d40480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322#discussion_r5065884022
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
> @@ -0,0 +1,44 @@
> [...]
> +{ config, lib, ... }:
> +
> +let
> +  exemptions = [
> +    "binsh"
> +    "etc"
> +    "modprobe"
> +    "specialfs"

This needs to be removed now, right?
