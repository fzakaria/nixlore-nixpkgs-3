From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Wed, 27 Feb 2019 20:23:56 +0000
Message-ID: <56323.rc260928690@nixpkgs.nixlore.dev>
In-Reply-To: <56323.patch.de9c9850978b@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.patch.de9c9850978b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r260928690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-kernel/default.nix b/pkgs/development/python-modules/ansible-kernel/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, ansible-runner
> +, ansible
> +, python
> +}:
> +
> +let
> +  kernelSpecFile = writeText "kernel.json" (builtins.toJSON {
> +       argv = [ "${python.interpreter}" "-m" "ansible_kernel" "-f" "{connection_file}" ];

```suggestion
    argv = [ "${python.interpreter}" "-m" "ansible_kernel" "-f" "{connection_file}" ];
```
