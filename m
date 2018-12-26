From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tinyprog: init at 1.0.21
Date: Wed, 26 Dec 2018 18:33:15 +0000
Message-ID: <52878.rc244032558@nixpkgs.nixlore.dev>
In-Reply-To: <52878.patch.c9191fe5a6fe@nixpkgs.nixlore.dev>
References: <52878@nixpkgs.nixlore.dev> <52878.patch.c9191fe5a6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52878#discussion_r244032558
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyprog/default.nix b/pkgs/development/python-modules/tinyprog/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tinyprog";
> +  version = "1.0.21";
> +  format = "wheel";
> +
> +  src = fetchPypi ({

Avoid using wheels. Instead, fetch from GitHub
https://github.com/tinyfpga/TinyFPGA-Bootloader/tree/master/programmer
Note the source is in a subfolder so `sourceRoot` needs to be set.
