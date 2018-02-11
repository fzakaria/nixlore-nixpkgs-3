From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 13:22:56 +0000
Message-ID: <34835.rc167434747@nixpkgs.nixlore.dev>
In-Reply-To: <34835.rc167434532@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev> <34835.rc167434532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#discussion_r167434747
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, xorgserver, pytest, i3, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "i3ipc";
> +  version = "1.4.0";
> +
> +  src = fetchurl {

Is it really better? With `fetchurl` one can change only `version` and `sha256` when with `fetchFromGitHub` the `rev` also should be specified. Probably, there is a way to download by tags and not revision?
