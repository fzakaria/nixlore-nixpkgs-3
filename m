From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Thu, 21 Nov 2019 17:58:04 +0000
Message-ID: <73819.rc349234624@nixpkgs.nixlore.dev>
In-Reply-To: <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r349234624
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,11 +1,11 @@
> [...]
> +, enableThreading ? true, coreutils, makeWrapper
>  }:
>  
>  with lib;
>  
>  # We can only compile perl with threading on platforms where we have a
> -# real glibc in the stdenv.
> +# real glibc in the stdenv or on Darwin (due to defaulting to clang).

This implies it would build without glibc on other platforms if using Clang.
