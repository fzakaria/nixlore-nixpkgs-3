From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Thu, 21 May 2020 08:55:51 +0000
Message-ID: <87855.rc428530126@nixpkgs.nixlore.dev>
In-Reply-To: <87855.patch.495e35e0b3f4@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev> <87855.patch.495e35e0b3f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#discussion_r428530126
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -47,6 +49,7 @@ let
>    removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
>  
>    deleteFlag = if deleteVendor then "true" else "false";
> +  regenFlag = if regenGoMod then "true" else "false";

You can use `boolToString regenGoMod` instead of writing this manually.
