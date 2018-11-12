From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Mon, 12 Nov 2018 02:31:13 +0000
Message-ID: <48120.rc232521629@nixpkgs.nixlore.dev>
In-Reply-To: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev> <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120#discussion_r232521629
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchgit, makeWrapper, lib, pkgs ? import <nixpkgs> {} }:
> +with pkgs;

Derivations in `nixpkgs` *never* use `pkgs`, and neither would `import <nixpkgs>`. `mkDerivation` and `callPackage` handles dependency injection.

Additionally, using `with` is an issue, as here it makes everything available without proper dependency injection.
