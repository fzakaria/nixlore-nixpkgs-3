From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.curio: patch tests
Date: Wed, 29 May 2019 22:45:50 +0000
Message-ID: <62232.rc288797733@nixpkgs.nixlore.dev>
In-Reply-To: <62232.patch.82d1330c1c05@nixpkgs.nixlore.dev>
References: <62232@nixpkgs.nixlore.dev> <62232.patch.82d1330c1c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62232#discussion_r288797733
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curio/default.nix b/pkgs/development/python-modules/curio/default.nix
> @@ -22,6 +22,7 @@ buildPythonPackage rec {
>    # test_aside_basic times out,
>    # test_aside_cancel fails because modifies PYTHONPATH and cant find pytest
>    checkPhase = ''
> +    rm -r tests/__pycache__ # was packaged with this accidentally

would you mind adding a link to the curio issue here? besides that LGTM
