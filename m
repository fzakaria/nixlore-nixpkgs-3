From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_WIP_buildPythonPackage:_rename_options_to_build?= =?utf-8?q?Flags,_installFlags_an=E2=80=A6?=
Date: Mon, 15 Jul 2019 16:53:06 +0000
Message-ID: <64812.rc303535111@nixpkgs.nixlore.dev>
In-Reply-To: <64812.patch.8b316b4d8319@nixpkgs.nixlore.dev>
References: <64812@nixpkgs.nixlore.dev> <64812.patch.8b316b4d8319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64812#discussion_r303535111
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
> @@ -4,10 +4,13 @@
> [...]
> -# Additional flags to pass to "pip install".
> +# `install-options` to pass to `pip install`.
>  , installFlags ? []
>  , ... } @ attrs:
>  
> +let
> +  installFlagsString = lib.concatMapStringsSep " " (option: "--install-option ${option}") installFlags;
> +

I'm able to build python packages again after these two changes
```suggestion
in
```
