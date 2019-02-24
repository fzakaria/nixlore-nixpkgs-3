From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 22:40:04 +0000
Message-ID: <56323.rc259644906@nixpkgs.nixlore.dev>
In-Reply-To: <56323.patch.d77c6111626f@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.patch.d77c6111626f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259644906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ansible";
> +    repo = "ansible-lint";
> +    rev = "v${version}";
> +    sha256 = "06vys67lgdmd5fjflicd4zrngdzqr6qj90wy33va9ndlkdn5xzcf";
> +  };
> +
> +  buildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools_scm ];
```
