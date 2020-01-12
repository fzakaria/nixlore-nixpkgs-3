From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Sun, 12 Jan 2020 04:37:20 +0000
Message-ID: <74091.rc365557257@nixpkgs.nixlore.dev>
In-Reply-To: <74091.r341553587@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.r341553587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r365557257
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/querystring_parser/default.nix b/pkgs/development/python-modules/querystring_parser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "644fce1cffe0530453b43a83a38094dbe422ccba8c9b2f2a1c00280e14ca8a62";
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  checkPhase = "python querystring_parser/tests.py";

```suggestion
  checkPhase = "${python.interpreter} querystring_parser/tests.py";
```
