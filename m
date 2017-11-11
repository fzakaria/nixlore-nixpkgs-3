From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yowsup: disable python2 build
Date: Sat, 11 Nov 2017 08:42:06 +0000
Message-ID: <31519.rc150378882@nixpkgs.nixlore.dev>
In-Reply-To: <31519.patch.14c13ed3900c@nixpkgs.nixlore.dev>
References: <31519@nixpkgs.nixlore.dev> <31519.patch.14c13ed3900c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31519#discussion_r150378882
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
> @@ -1,10 +1,14 @@
> -{ buildPythonPackage, stdenv, fetchFromGitHub, six, python-axolotl, pytest }:
> +{ buildPythonPackage, stdenv, fetchFromGitHub, six, python-axolotl, pytest
> +, disabled

don't add it as parameter. Just add it directly to the call to `buildPythonPackage`.
