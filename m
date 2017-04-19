From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Wed, 19 Apr 2017 15:28:19 +0000
Message-ID: <25021.rc112234854@nixpkgs.nixlore.dev>
In-Reply-To: <25021.r33531730@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.r33531730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112234854
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, pythonPackages, fetchurl, openssl, makeWrapper }:

It would be better to depend on `pytest` explictly here instead of using `pythonPackages`. The `callPackage` from `python-packages.nix` does not explictly define `pythonPackages`, so this `pythonPackages` here might be a for a different python version than what `buildPythonApplication` expects.
