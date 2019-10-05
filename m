From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor Synapse plugins, add matrix-synapse-pam
Date: Sat, 05 Oct 2019 10:29:17 +0000
Message-ID: <70327.rc331742197@nixpkgs.nixlore.dev>
In-Reply-To: <70327.patch.9f0da72abc39@nixpkgs.nixlore.dev>
References: <70327@nixpkgs.nixlore.dev> <70327.patch.9f0da72abc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70327#discussion_r331742197
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,27 +1,13 @@
> -{ lib, stdenv, python3, openssl
> -, enableSystemd ? stdenv.isLinux
> +{ stdenv, lib, python, buildPythonApplication, fetchPypi

`python` seems to be an alias for `python2`, not `python3`.
https://github.com/NixOS/nixpkgs/blob/daac44f/pkgs/top-level/all-packages.nix#L8873
