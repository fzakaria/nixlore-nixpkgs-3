From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 15:08:04 +0000
Message-ID: <37252.rc175468790@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.b75602df6e3f@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.b75602df6e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175468790
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -31,6 +31,9 @@ let
>      options = callLibs ./options.nix;
>      types = callLibs ./types.nix;
>  
> +    # type checking plain nix values
> +    types-simple = callLibs ./types-simple.nix;

Please use camelCase for attribute names.
