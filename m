From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 21:34:56 +0000
Message-ID: <44244.rc206329891@nixpkgs.nixlore.dev>
In-Reply-To: <44244.patch.82e56a56ec83@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev> <44244.patch.82e56a56ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#discussion_r206329891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
> @@ -22,9 +22,13 @@ in buildPythonPackage rec {
>  
>    buildInputs = [ ft pillow ];
>  
> +  # Remove all the test files that require access to the internet to pass.

Is that also the case for the two that were already disabled?
