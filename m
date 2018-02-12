From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-mock: 1.6.0 -> 1.6.3
Date: Mon, 12 Feb 2018 12:07:02 +0000
Message-ID: <34889.rc167536508@nixpkgs.nixlore.dev>
In-Reply-To: <34889.patch.1674636aa75a@nixpkgs.nixlore.dev>
References: <34889@nixpkgs.nixlore.dev> <34889.patch.1674636aa75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34889#discussion_r167536508
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
> @@ -37,7 +37,7 @@ buildPythonPackage rec {
>    # other hand doesn't support Python 3.3). So, just disable Python 2.
>    disabled = !isPy3k;
>  
> -  buildInputs = [ pytest pytestcov pytest-mock glibcLocales ];
> +  checkInputs = [ pytest pytestcov pytest-mock mock glibcLocales ];

Is `pytest-mock` required by Nikola? I couldn't see it listed in the requirements files nor in setup.py. If not, maybe it could be removed?
