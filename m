From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix texlive on darwin
Date: Sun, 23 Oct 2016 18:10:38 +0000
Message-ID: <19800.rc84600893@nixpkgs.nixlore.dev>
In-Reply-To: <19800.patch.6f7504d45062@nixpkgs.nixlore.dev>
References: <19800@nixpkgs.nixlore.dev> <19800.patch.6f7504d45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19800#discussion_r84600893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
> @@ -5,18 +5,18 @@
> [...]
>  , withModules ? [
> -    "bindings/glibc"
>      "pcre"
>      "rawsock"
> -    "wildcard"
> -    "zlib"
>    ]
> +  ++ stdenv.lib.optional stdenv.isLinux [ "bindings/glibc" "zlib" "wildcard" ]

`optionals`, please, to avoid nested lists.
