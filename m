From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.thinc: 7.4.0 -> 7.4.1
Date: Thu, 28 May 2020 22:11:50 +0000
Message-ID: <89022.rc432152960@nixpkgs.nixlore.dev>
In-Reply-To: <89022.rc431267250@nixpkgs.nixlore.dev>
References: <89022@nixpkgs.nixlore.dev> <89022.rc431267250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89022#discussion_r432152960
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

> I was a bit hesitant, since IIRC they broke something before in a minor bump (which is probably why they set a hard constraint). But since they are working on thinc 0.8 now, it's not very likely to break now.

This is why tests are important :), so we should see breakages if thinc is updated.

Either way, nix doesn't follow conventional python version bound guidelines anyway.
