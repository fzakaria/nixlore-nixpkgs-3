From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fastparquet: init at 0.2.1
Date: Sun, 24 Feb 2019 13:16:19 +0000
Message-ID: <56027.rc259619977@nixpkgs.nixlore.dev>
In-Reply-To: <56027.patch.bca044c8716d@nixpkgs.nixlore.dev>
References: <56027@nixpkgs.nixlore.dev> <56027.patch.bca044c8716d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56027#discussion_r259619977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "183wdmhnhnlsd7908n3d2g4qnb49fcipqfshghwpbdwdzjpa0day";
> +  };
> +
> +  buildInputs = [ pytestrunner ];

```suggestion
  nativeBuildInputs = [ pytestrunner ];
```
