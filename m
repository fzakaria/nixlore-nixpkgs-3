From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.blis: 0.2.4 -> 0.4.0, pythonPackages.thinc: 7.0.8 -> 7.1.0
Date: Mon, 30 Sep 2019 14:23:42 +0000
Message-ID: <67716.rc329605470@nixpkgs.nixlore.dev>
In-Reply-To: <67716.patch.0cca8578aecd@nixpkgs.nixlore.dev>
References: <67716@nixpkgs.nixlore.dev> <67716.patch.0cca8578aecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67716#discussion_r329605470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -34,7 +34,9 @@ buildPythonPackage rec {
> 
>    prePatch = ''
>      substituteInPlace setup.py \
> -      --replace "plac<1.0.0,>=0.9.6" "plac>=0.9.6"
> +      --replace "plac<1.0.0,>=0.9.6" "plac>=0.9.6" \
> +      --replace "thinc>=7.0.8,<7.1.0" "thinc>=7.0.8" \

kind of a small point, but if you want to get rid of version bounds, you can just name the package itself
```suggestion
      --replace "thinc>=7.0.8,<7.1.0" "thinc" \
```
