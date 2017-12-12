From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Tue, 12 Dec 2017 20:11:38 +0000
Message-ID: <32365.rc156482524@nixpkgs.nixlore.dev>
In-Reply-To: <32365.rc155123329@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev> <32365.rc155123329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#discussion_r156482524
X-GitHub-Login: vcunat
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

Oh, I think this will be a good way to clean https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-errors 👍
