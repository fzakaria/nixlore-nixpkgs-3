From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.markdownsuperscript: init at 2.0.0
Date: Fri, 30 Jun 2017 10:51:34 +0000
Message-ID: <26985.rc125013469@nixpkgs.nixlore.dev>
In-Reply-To: <26985.patch.ac86016094b5@nixpkgs.nixlore.dev>
References: <26985@nixpkgs.nixlore.dev> <26985.patch.ac86016094b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26985#discussion_r125013469
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13451,6 +13451,26 @@ in {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/M/MarkdownSuperscript/MarkdownSuperscript-${version}.tar.gz";
> +      sha256 = "1dsx21h9hkx098d5azpw81dcz23rrgzrwlymwv7jri348q26p748";
> +    };
> +
> +    propagatedBuildInputs = with self; [ markdown ];
> +
> +    doCheck = false;

add a comment when disabling tests
