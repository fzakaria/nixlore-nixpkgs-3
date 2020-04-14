From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: remove deprecated perl version, init python version at 2.14.1
Date: Tue, 14 Apr 2020 20:47:22 +0000
Message-ID: <85238.rc408425189@nixpkgs.nixlore.dev>
In-Reply-To: <85238.r393283254@nixpkgs.nixlore.dev>
References: <85238@nixpkgs.nixlore.dev> <85238.r393283254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85238#discussion_r408425189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linode-cli/default.nix b/pkgs/development/python-modules/linode-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, colorclass
> +, requests
> +, pyyaml
> +, enum34
> +, setuptools
> +}:
> +
> +buildPythonApplication rec {

buildPythonApplication shouldn't be used in `python-modules`, this should probably be moved to pkgs/tools/virtualization/linode-cli/default.nix, the top-level attr should be move to `all-packages`, and should look like:
```
  linode-cli = python3Packages.callPackage ../tools/virtualization/linode-cli/default.nix { };
```
