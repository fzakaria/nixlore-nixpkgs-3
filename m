From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Mon, 13 Mar 2017 14:02:51 +0000
Message-ID: <23801.rc105666355@nixpkgs.nixlore.dev>
In-Reply-To: <23801.rc105571351@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev> <23801.rc105571351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105666355
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-tools.nix b/pkgs/development/tools/pip-tools.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, pythonPackages }:
> +buildPythonPackage rec {

Actually, it did belong there because, while it is an application, users need it for the specific environment they're using it with. Therefore it has to be in `python-packages.nix`. It's the same as the `pip` package or `pytest`.
