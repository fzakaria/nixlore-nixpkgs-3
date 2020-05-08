From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Fri, 08 May 2020 15:46:30 +0000
Message-ID: <87206.rc422218793@nixpkgs.nixlore.dev>
In-Reply-To: <87206.patch.9b2bc7f9a58a@nixpkgs.nixlore.dev>
References: <87206@nixpkgs.nixlore.dev> <87206.patch.9b2bc7f9a58a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206#discussion_r422218793
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -730,4 +730,29 @@ self: super: builtins.intersectAttrs super {
> [...]
> +        # Temporarily deliver source from maralorns cloud to test before next neuron release
> +        url = "https://cloud.maralorn.de/s/SktzC25ZJccH84n/download";
> +        name = "neuron-0.3.1.0.tar.gz";
> +        sha256 = "0dcn4rh21yd1q3l40yfjsm6hcca621r8dh944cqvjh2bw6bxv2mi";
> +      };
> +      # neuron expects the neuron-search script to be in PATH at built-time.
> +      executableHaskellDepends = drv.executableHaskellDepends or [ ] ++ [
> +        (pkgs.runCommand "neuron-search" {

@cdepillabout Do you think this makeWrapper solution is fine? Or is there a better way to do this?
