From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Mon, 22 May 2017 09:08:11 +0000
Message-ID: <25658.rc117696784@nixpkgs.nixlore.dev>
In-Reply-To: <25658.rc117636863@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev> <25658.rc117636863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#discussion_r117696784
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -47,8 +48,6 @@ let
>  
>      atdgen = callPackage ../development/ocaml-modules/atdgen { };
>  
> -    base = callPackage ../development/ocaml-modules/base { };

The commit message might be misleading but these packages are not removed, the duplicated definition is removed but it will be transparent for users of these packages (since e.g. `ocamlPackages.janeStreet.base` is reexported as `ocamlPackages.base`).
