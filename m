From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Wed, 14 Mar 2018 19:02:25 +0000
Message-ID: <36899.rc174576812@nixpkgs.nixlore.dev>
In-Reply-To: <36899.rc174562536@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev> <36899.rc174562536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#discussion_r174576812
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
> @@ -7,18 +7,17 @@
>  , python
>  , isPy3k
>  }:
> +
>  buildPythonPackage rec {
> -  name = "${pname}-${version}";
>    pname = "ftfy";
> -  # latest is 5.1.1, buy spaCy requires 4.4.3

I can open a PR but I very much doubt that it will be accepted.
Spacy is still very much supporting python2.7 and ftfy v5 dropped support for python3.
The v4 branch of ftfy still gets some updates so I doubt the maintainer of Spacy will accept working with two different versions of ftfy as that would make keeping the 2.7 compatibility that much harder.
