From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown-macros: init at 0.1.2
Date: Thu, 27 Oct 2016 11:37:00 +0000
Message-ID: <19860.rc85318604@nixpkgs.nixlore.dev>
In-Reply-To: <19860.patch.6d4aa25e3571@nixpkgs.nixlore.dev>
References: <19860@nixpkgs.nixlore.dev> <19860.patch.6d4aa25e3571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19860#discussion_r85318604
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13721,6 +13721,38 @@ in {
> [...]
> +
> +    prePatch = ''
> +      substituteInPlace setup.py --replace "distribute" "setuptools"
> +    '';
> +
> +    propagatedBuildInputs = with self; [ markdown ];
> +
> +    doCheck = false;

I forgot to mention it in my previous comment, but then we would also put a note here explaining why the tests were disabled.
