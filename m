From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: 0.620 -> 0.630
Date: Tue, 18 Sep 2018 07:44:27 +0000
Message-ID: <46788.c422289802@nixpkgs.nixlore.dev>
In-Reply-To: <46788@nixpkgs.nixlore.dev>
References: <46788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46788#issuecomment-422289802
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it thanks for the fix.

Le mar. 18 sept. 2018 à 16:06, Jörg Thalheim <notifications@github.com> a
écrit :

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/mypy/extensions.nix
> <https://github.com/NixOS/nixpkgs/pull/46788#discussion_r218318697>:
>
> > @@ -0,0 +1,25 @@
> +{ stdenv, fetchPypi, buildPythonPackage, typing, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "mypy_extensions";
> +  version = "0.4.1";
> +
> +  # Tests not included in pip package.
> +  doCheck = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04h8brrbbx151dfa2cvvlnxgmb5wa00mhd2z7nd20s8kyibfkq1p";
> +  };
> +
> +  disabled = !isPy3k;
>
> 080b3ef
> <https://github.com/NixOS/nixpkgs/commit/080b3ef0b59622a7b805b85ea565b6ab27a062bd>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/46788#discussion_r218318697>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOrq6cHY0mofmLLD_Y0BwXli4SEi5ks5ucJtagaJpZM4WsLWA>
> .
>
