From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photon: 1.0.7 -> 1.3.0
Date: Wed, 01 May 2019 21:40:14 +0000
Message-ID: <60640.rc280226532@nixpkgs.nixlore.dev>
In-Reply-To: <60640.rc280215352@nixpkgs.nixlore.dev>
References: <60640@nixpkgs.nixlore.dev> <60640.rc280215352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60640#discussion_r280226532
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.9.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0i0prgwrmm157h6fa5bx9wm0m70qq2nhzp743374a94p9s766rpp";
> +  };
> +
> +  doCheck = false;

So these modules would be a candidate for `checkInputs`.

Running unit tests for interpreted languages like python are important to catch breakages when dependencies are bumped, even more than with compiled languages.
