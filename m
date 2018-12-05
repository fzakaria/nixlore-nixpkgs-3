From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 05 Dec 2018 20:28:04 +0000
Message-ID: <48803.rc239225457@nixpkgs.nixlore.dev>
In-Reply-To: <48803.rc239016814@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.rc239016814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r239225457
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -22,16 +22,18 @@
> [...]
>  , # Allow a configuration attribute set to be passed in as an argument.
>    config ? {}
>  
>  , # List of overlays layers used to extend Nixpkgs.
>    overlays ? []
>  
> +, # List of overlays to apply to target packages only.
> +  crossOverlays ? []

Yeah we should add LLVM-based cross. That is the easier part of iOS host-is-darwin cross, which is context in which I last worked on that. (i.e. I should have been worked on the lower hanging fruit but didn't.)
