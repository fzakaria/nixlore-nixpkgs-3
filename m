From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sun, 26 Aug 2018 03:47:19 +0000
Message-ID: <45633.rc212814133@nixpkgs.nixlore.dev>
In-Reply-To: <45633.rc212809106@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev> <45633.rc212809106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#discussion_r212814133
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/hunspell-1.6.patch b/pkgs/development/haskell-modules/patches/hunspell-1.6.patch
> @@ -0,0 +1,30 @@
> +diff -Naur hunspell-hs-0.1.0.0.orig/hunspell-hs.cabal hunspell-hs-0.1.0.0/hunspell-hs.cabal

That would include the `extra-source-files:` line mentioning files, which aren't present on hackage. I think Cabal would stumble about that, but I can try it.
