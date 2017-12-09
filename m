From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ber_metaocaml: (re)init at 104
Date: Sat, 09 Dec 2017 06:42:34 +0000
Message-ID: <32494.rc155914893@nixpkgs.nixlore.dev>
In-Reply-To: <32494.patch.08dfb9567320@nixpkgs.nixlore.dev>
References: <32494@nixpkgs.nixlore.dev> <32494.patch.08dfb9567320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32494#discussion_r155914893
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml-104.nix b/pkgs/development/compilers/ocaml/ber-metaocaml-104.nix
> @@ -7,52 +7,70 @@ let
> [...]
> +    url = "http://okmij.org/ftp/ML/ber-metaocaml-104.tar.gz";
> +    sha256 = "1gmwlxairxqcmqa2r6kbf8b4dxc7pfhfbh48g1s14d3z20rj8nib";
>    };
>  
>    # Needed to avoid a SIGBUS on the final executable on mips
>    NIX_CFLAGS_COMPILE = if stdenv.isMips then "-fPIC" else "";
>  
>    patches = optionals stdenv.isDarwin [ ./gnused-on-osx-fix.patch ];

This patch does not apply. Is it needed?
