From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacy: Fix build
Date: Wed, 05 Sep 2018 08:17:59 +0000
Message-ID: <46090.rc215174799@nixpkgs.nixlore.dev>
In-Reply-To: <46090.rc215173484@nixpkgs.nixlore.dev>
References: <46090@nixpkgs.nixlore.dev> <46090.rc215173484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46090#discussion_r215174799
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -37,7 +37,8 @@ buildPythonPackage rec {
>        --replace "ftfy==" "ftfy>=" \
>        --replace "msgpack-python==" "msgpack-python>=" \
>        --replace "msgpack-numpy==" "msgpack-numpy>=" \
> -      --replace "pathlib" "pathlib; python_version<\"3.4\""
> +      --replace "thinc>=6.10.3,<6.11.0" "thinc>=6.10.3,<6.12.0" \
> +      --replace "plac<1.0.0,>=0.9.6" "plac<1.1.0,>=0.9.6"

I could do that, but I am not sure how much these packages stick to semver or any API stability for that matter ;). I did some small tests to confirm that plac 1.0 and thinc 6.11 work with spacy.

But I'll update the PR without these upper bounds.
