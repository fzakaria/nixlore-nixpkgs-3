From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.purescript-psa: init at 0.7.3
Date: Sat, 30 Nov 2019 08:41:36 +0000
Message-ID: <74727.rc352273826@nixpkgs.nixlore.dev>
In-Reply-To: <74727@nixpkgs.nixlore.dev>
References: <74727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727#discussion_r352273826
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-13_x"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:

I'm quite worried about this change.  It seems strange that `generate.sh` would replace `pkgs.nodejs-13_x` with `pkgs.nodejs-8_x` in this file (since it is composition-v*13*.nix).

I can remove this change from this PR if necessary.
