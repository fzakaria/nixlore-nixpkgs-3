From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-restful: disable broken test
Date: Wed, 27 Jun 2018 19:39:55 +0000
Message-ID: <42667.rc198616645@nixpkgs.nixlore.dev>
In-Reply-To: <42667.rc198613874@nixpkgs.nixlore.dev>
References: <42667@nixpkgs.nixlore.dev> <42667.rc198613874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42667#discussion_r198616645
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
> @@ -17,6 +17,9 @@ buildPythonPackage rec {
>    patchPhase = if isPy3k then ''
>      rm tests/test_crypto.py tests/test_paging.py
>      '' else null;
> +  preCheck=''

Done.
