From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.autoflake: init at 1.0
Date: Tue, 21 Nov 2017 10:18:51 +0000
Message-ID: <31879.rc152230809@nixpkgs.nixlore.dev>
In-Reply-To: <31879.patch.26715fe75a46@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev> <31879.patch.26715fe75a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879#discussion_r152230809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pyflakes }:
> +
> +buildPythonPackage rec {

This does not look a library to me. If so, can you use `buildPythonApplication` and move it to `all-packages.nix`?
