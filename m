From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tablib: fix build
Date: Sat, 17 Mar 2018 14:15:34 +0000
Message-ID: <37247.rc175259306@nixpkgs.nixlore.dev>
In-Reply-To: <37247.patch.4a0c0401b53d@nixpkgs.nixlore.dev>
References: <37247@nixpkgs.nixlore.dev> <37247.patch.4a0c0401b53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37247#discussion_r175259306
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tablib/default.nix b/pkgs/development/python-modules/tablib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.12.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "11wxchj0qz77dn79yiq30k4b4gsm429f4bizk4lm4rb63nk51kxq";
> +  };
> +
> +  buildInputs = [ pytest unicodecsv pandas ];

`checkInputs`? (at least `pytest`)
