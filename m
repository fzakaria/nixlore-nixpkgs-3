From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Mon, 25 Nov 2019 08:40:26 +0000
Message-ID: <73819.rc350044903@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc349234624@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc349234624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r350044903
X-GitHub-Login: knl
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

Good point. Will try to reword.
