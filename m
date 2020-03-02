From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Mon, 02 Mar 2020 08:59:57 +0000
Message-ID: <80812.rc386264505@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc386151311@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc386151311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386264505
X-GitHub-Login: doronbehar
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

Actually, it was added by me, intentionally. The idea is that it'd be easy to just uncomment this line and get a working derivation, if someone would ever want to test that..
