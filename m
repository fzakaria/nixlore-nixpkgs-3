From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 23:21:28 +0000
Message-ID: <80812.rc386151311@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386151311
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
> @@ -99,17 +99,17 @@ stdenv.mkDerivation rec {
>      # production build flags
>      "--disable-maintainer-mode"
>      "--enable-session-policy-local=builtin"
> -    # This is for building and running tests (probably enabled by default),
> -    # --enable-tests installs the tests as well
> +    # for building and running tests
> +    # --enable-tests # installs the tests, we don't want that

Sorry, that single `#` slipped in there, you can remove it again.
```suggestion
    # --enable-tests installs the tests, we don't want that
```
