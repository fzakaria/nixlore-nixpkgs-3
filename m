From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyre: 0.0.20 -> 0.0.22
Date: Sat, 06 Apr 2019 13:08:39 +0000
Message-ID: <58618.rc272795269@nixpkgs.nixlore.dev>
In-Reply-To: <58618@nixpkgs.nixlore.dev>
References: <58618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58618#discussion_r272795269
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -55,6 +55,8 @@ let
>  
>      base64 = callPackage ../development/ocaml-modules/base64 { };
>  
> +    base64_3_1_0 = callPackage ../development/ocaml-modules/base64/v3_1_0.nix { };

This attribute is too specific. `base64_3` should be enough.

Also, I would rather like a specific name for the legacy version (`base64_2`).
