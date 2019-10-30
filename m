From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cherrypy: 18.1.2 -> 18.3.0 and fix tests
Date: Wed, 30 Oct 2019 10:58:34 +0000
Message-ID: <72276.rc340548830@nixpkgs.nixlore.dev>
In-Reply-To: <72276.rc340390418@nixpkgs.nixlore.dev>
References: <72276@nixpkgs.nixlore.dev> <72276.rc340390418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72276#discussion_r340548830
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -7,29 +7,24 @@
> [...]
>      pname = "CherryPy";
>      inherit version;
> -    sha256 = "1w3hpsg7q8shdmscmbqk00w90lcw3brary7wl1a56k5h7nx33pj8";
> +    sha256 = "0q6cs4vrv0rwim4byxfizrlp4h6hmwg3n4baz0ga66vvgiz6hgk8";
>    };
>  
> -  # Remove patches once 96b34df and 14c12d2
> +  # Remove patches once 88d2163 and 713f672

True. The [upstream PR](https://github.com/cherrypy/cherrypy/pull/1820) has two commits. One of them does not apply to the released version, because it reverts a change of a commit that happened after release, I think.

We can just drop or reword that line, to say something like "drop patches on next release", which tends to be self-evident anyways, because they fail to apply.
