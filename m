From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Wed, 06 Dec 2017 01:48:13 +0000
Message-ID: <32365.rc155128114@nixpkgs.nixlore.dev>
In-Reply-To: <32365.rc155123329@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev> <32365.rc155123329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#discussion_r155128114
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -126,7 +126,7 @@ let
>        '';
>  
>    throwEvalHelp = { reason , errormsg ? "" }:
> -    throw (''
> +    (if reason != "unknown-meta" then throw else (x : builtins.trace x true)) (''

If we play our cards right, we could take `evaluation aborted with the following error message: ‘Package ‘aangifte2006-1’ in /home/grahamc/projects/nixpkgs/pkgs/applications/taxes/aangifte-2006/default.nix:15 has an invalid meta attrset:
` parse the path an line, and leave in-line feedback on PRs..........
