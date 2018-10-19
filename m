From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Fri, 19 Oct 2018 19:59:09 +0000
Message-ID: <46304.rc226765429@nixpkgs.nixlore.dev>
In-Reply-To: <46304.rc226481549@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev> <46304.rc226481549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#discussion_r226765429
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -1,10 +1,10 @@
> [...]
> -, file, which
> +, file, which, ncurses
>  , autoreconfHook
>  , git
>  , texinfo
>  , qtbase ? null
> -, withPython ? false, swig2 ? null, python ? null
> +, pythonSupport ? false, swig2 ? null, python ? null

Ok, thanks for elaborating. You're right, due to `pythonPackages.gpgme` this shouldn't cause much problems :)
