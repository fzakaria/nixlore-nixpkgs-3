From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyarrow
Date: Sun, 25 Feb 2018 23:09:45 +0000
Message-ID: <35589.rc170472109@nixpkgs.nixlore.dev>
In-Reply-To: <35589.patch.90c3c6d55af4@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev> <35589.patch.90c3c6d55af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589#discussion_r170472109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  buildInputs = [
> +    boost
> +    (pkgs.thrift.override { withStatic = true; })
> +  ];
> +};
> +in buildPythonPackage rec {
> +  # Loosely based on the instructions here: https://arrow.apache.org/docs/python/development.html
> +  name = "${pname}-${version}";

no `name`
