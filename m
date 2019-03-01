From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Fri, 01 Mar 2019 19:50:26 +0000
Message-ID: <56323.rc261736458@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc260928690@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc260928690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r261736458
X-GitHub-Login: costrouc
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

Fixed
