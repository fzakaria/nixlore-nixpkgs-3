From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygraphviz: fix build
Date: Thu, 22 Jun 2017 05:28:36 +0000
Message-ID: <26752.rc123423970@nixpkgs.nixlore.dev>
In-Reply-To: <26752.patch.d8027bd9c4a7@nixpkgs.nixlore.dev>
References: <26752@nixpkgs.nixlore.dev> <26752.patch.d8027bd9c4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26752#discussion_r123423970
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "00ck696rddjnrwfnh1zw87b9xzqfm6sqjy6kqf6kmn1xwsi6f19a";
> +  };
> +
> +  buildInputs = [ doctest-ignore-unicode mock nose ];
> +  propagatedBuildInputs = [ graphviz pkgconfig ];
> +
> +  doCheck = false;

always include a comment motivating why
