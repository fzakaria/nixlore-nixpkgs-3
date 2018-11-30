From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix 4 broken builds in python-unstable
Date: Fri, 30 Nov 2018 21:55:40 +0000
Message-ID: <51279.rc238014550@nixpkgs.nixlore.dev>
In-Reply-To: <51279.rc237924545@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev> <51279.rc237924545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279#discussion_r238014550
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -16,6 +16,7 @@
>  buildPythonPackage rec {
>    pname = "gidgethub";
>    version = "3.0.0";
> +  format = "flit";

I thought so too but it does not build without `format = "flit";`. Here is the error message.

```bash
these derivations will be built:
  /nix/store/qw39libx4yhj00c7wxz9wjnjvkykq343-python3.7-gidgethub-3.0.0.drv
building '/nix/store/qw39libx4yhj00c7wxz9wjnjvkykq343-python3.7-gidgethub-3.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/zpnz9frn34alsi4a5nkd0f95vl17k6zb-gidgethub-3.0.0.tar.gz
source root is gidgethub-3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1536623112 of file gidgethub-3.0.0/README.rst
patching sources
configuring
building
error in gidgethub setup command: 'extras_require' must be a dictionary whose values are strings or lists of strings containing valid project/version requirement specifiers.
builder for '/nix/store/qw39libx4yhj00c7wxz9wjnjvkykq343-python3.7-gidgethub-3.0.0.drv' failed with exit code 1
```
