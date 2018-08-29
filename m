From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 29 Aug 2018 15:12:26 +0000
Message-ID: <45644.rc213718941@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213718941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/PyMsgBox/default.nix b/pkgs/development/python-modules/PyMsgBox/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  # Finding tests fails
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple, cross-platform, pure Python module for JavaScript-like message boxes";
> +    homepage = "https://github.com/asweigart/PyMsgBox";

Homepage says this depends on tkinter. Btw, you should leave out the quotes.
