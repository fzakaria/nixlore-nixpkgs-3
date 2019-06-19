From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ez_setup: init at 0.9.0
Date: Wed, 19 Jun 2019 17:27:43 +0000
Message-ID: <63508.rc295417165@nixpkgs.nixlore.dev>
In-Reply-To: <63508.rc295273655@nixpkgs.nixlore.dev>
References: <63508@nixpkgs.nixlore.dev> <63508.rc295273655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63508#discussion_r295417165
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ez_setup/default.nix b/pkgs/development/python-modules/ez_setup/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv
> +, fetchPypi
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {

Hey for whatever reason the package breaks when `rec` is removed. I suspect that it has to do with the use of `inherit`?
