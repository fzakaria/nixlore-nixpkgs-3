From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyarrow
Date: Sun, 25 Feb 2018 23:18:04 +0000
Message-ID: <35589.rc170472478@nixpkgs.nixlore.dev>
In-Reply-To: <35589.patch.90c3c6d55af4@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev> <35589.patch.90c3c6d55af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589#discussion_r170472478
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    boost
> +    (pkgs.thrift.override { withStatic = true; })
> +  ];
> +};
> +in buildPythonPackage rec {

I think all the above code would be more readable if it was indented by 2 spaces and if a blank line was inserted between different packages.
On a side note, why are these not provided in `all-packages.nix`?
