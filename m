From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Wed, 19 Feb 2020 17:54:48 +0000
Message-ID: <80435.rc381443515@nixpkgs.nixlore.dev>
In-Reply-To: <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev> <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#discussion_r381443515
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decorator/default.nix b/pkgs/development/python-modules/decorator/default.nix
> @@ -12,9 +14,11 @@ buildPythonPackage rec {
>      sha256 = "54c38050039232e1db4ad7375cfce6748d7b41c29e95a081c8a6d2c30364a2ce";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace src/tests/test.py --replace "DocumentationTestCase" "NoDocumentation"
> -  '';
> +  patches = lib.optional isPy27

As discussed with @disassembler in IRC, let's merge this, we shouldn't block this many package builds much longer.

But I'm pretty sure this should be removed again here, I don't think this failure has anything to do with python 2. Not applying it to python 3 might result in future random build failures again.
