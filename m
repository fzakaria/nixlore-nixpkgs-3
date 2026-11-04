From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 15:50:41 +0000
Message-ID: <582923.rc4469802248@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4469024171@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4469024171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469802248
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104155041.nBYUa_NrquaZF8IhcJibuj5c6gu70nuEjz1UZH5VE_A@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "hassette";
> +  version = "0.62.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;

Now fetches the GitHub tag.
