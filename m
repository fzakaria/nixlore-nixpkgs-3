From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Mon, 29 Jul 2019 10:43:42 +0000
Message-ID: <62771.rc308165458@nixpkgs.nixlore.dev>
In-Reply-To: <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308165458
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -54,6 +54,14 @@ in {
>          '';
>        };
>  
> +      startSystemWide = mkOption {

After some discussion involving `tmpfiles` and the appropriateness of specifying normal users for NixOS modules (which I'm almost certain you were a part of, sorry if I'm mistaken...) I think this option might become at least a little bit of a pattern going forward. That being said it is always good to have consistent naming conventions. `startSystemWide` is a very clear name so we should all agree to push this name as a loose 'standard' going forward, yeah?
