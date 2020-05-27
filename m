From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.thinc: 7.4.0 -> 7.4.1
Date: Wed, 27 May 2020 16:12:09 +0000
Message-ID: <89022.rc431267250@nixpkgs.nixlore.dev>
In-Reply-To: <89022.patch.7d29084ea60e@nixpkgs.nixlore.dev>
References: <89022@nixpkgs.nixlore.dev> <89022.patch.7d29084ea60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89022#discussion_r431267250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -53,6 +53,10 @@ buildPythonPackage rec {
>    #   ${python.interpreter} -m pytest spacy/tests --vectors --models --slow
>    # '';
> 
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "thinc==7.4.0" "thinc>=7.4.0,<7.5.0"

We should take up to the next major bump, minor bumps shouldn't introduce breaking changes. Also we will have to revisit this again if they do another minor bump
```suggestion
    substituteInPlace setup.cfg --replace "thinc==7.4.0" "thinc>=7.4.0,<8"
```
