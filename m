From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-permissionedforms: rename from permissionedforms
Date: Fri, 01 Jan 2027 14:31:27 +0000
Message-ID: <609358.rc5117072507@nixpkgs.nixlore.dev>
In-Reply-To: <609358.patch.b9be43c31498@nixpkgs.nixlore.dev>
References: <609358@nixpkgs.nixlore.dev> <609358.patch.b9be43c31498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609358#discussion_r5117072507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-permissionedforms/default.nix b/pkgs/development/python-modules/django-permissionedforms/default.nix
> @@ -7,15 +7,15 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> -  pname = "permissionedforms";
> +buildPythonPackage (finalAttrs: {
> +  pname = "django-permissionedforms";
>    version = "0.1";
>    format = "setuptools";

It would be nice to switch to
```suggestion
  pyproject = true;
```
as well as `build-system` and `dependencies` in a follow-up PR.
