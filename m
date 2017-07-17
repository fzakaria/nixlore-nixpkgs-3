From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump Zope packages to support Python 3.6
Date: Mon, 17 Jul 2017 12:31:19 +0000
Message-ID: <27351.rc127694712@nixpkgs.nixlore.dev>
In-Reply-To: <27351.patch.4ebe73dc1bb6@nixpkgs.nixlore.dev>
References: <27351@nixpkgs.nixlore.dev> <27351.patch.4ebe73dc1bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27351#discussion_r127694712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zope_testrunner/default.nix b/pkgs/development/python-modules/zope_testrunner/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "4.7.0";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/z/zope.testrunner/${name}.zip";
> +    sha256 = "8ffcb4989829544a83d27e42b2eeb28f8fc134bd847d71ce8dca54f710526ef0";
> +  };
> +
> +  propagatedBuildInputs = [ zope_interface zope_exceptions zope_testing six ] ++ stdenv.lib.optional (!python.is_py3k or false) subunit;

`isPy3k` instead of `python.is_py3k`
