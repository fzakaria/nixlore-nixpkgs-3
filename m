From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 22:40:36 +0000
Message-ID: <56323.rc259644962@nixpkgs.nixlore.dev>
In-Reply-To: <56323.patch.d77c6111626f@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.patch.d77c6111626f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259644962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, ruamel_yaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ansible-lint";
> +  version = "4.1.0";
> +
> +  src = fetchFromGitHub {

Why not `fetchPypi`? Please add a comment.
