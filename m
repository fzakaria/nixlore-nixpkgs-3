From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.pass-git-helper: init at 0.4
Date: Fri, 21 Sep 2018 20:45:59 +0000
Message-ID: <47056.rc219622638@nixpkgs.nixlore.dev>
In-Reply-To: <47056.patch.dfea0aec1b9d@nixpkgs.nixlore.dev>
References: <47056@nixpkgs.nixlore.dev> <47056.patch.dfea0aec1b9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47056#discussion_r219622638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub, pyxdg }:
> +
> +buildPythonPackage rec {

okay. Now we have to decide if it is a python package that you want to use a dependency or an application where we use the executable from. This seems to be the latter one. In this case use `buildPythonApplication` and reference it in `pkgs/applications/version-management/git-and-tools/default.nix`. It will be then exposed as `gitAndTools.pass-git-helper`.
