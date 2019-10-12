From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor Synapse plugins, add matrix-synapse-pam
Date: Sat, 12 Oct 2019 17:51:10 +0000
Message-ID: <70327.rc334247390@nixpkgs.nixlore.dev>
In-Reply-To: <70327.rc331742197@nixpkgs.nixlore.dev>
References: <70327@nixpkgs.nixlore.dev> <70327.rc331742197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70327#discussion_r334247390
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,27 +1,13 @@
> -{ lib, stdenv, python3, openssl
> -, enableSystemd ? stdenv.isLinux
> +{ stdenv, lib, python, buildPythonApplication, fetchPypi

Nevermind, just noticed that the package was called with `python3.pkgs.callPackage` in `top-level/all-packages.nix`.
