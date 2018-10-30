From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Tue, 30 Oct 2018 12:59:17 +0000
Message-ID: <49264.rc229294218@nixpkgs.nixlore.dev>
In-Reply-To: <49264.patch.f7d9970df59d@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev> <49264.patch.f7d9970df59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#discussion_r229294218
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub, python3Packages }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  name = "cppclean-${version}";

Missed it the first time, but since we are fetching a non-release commit, [guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming) would recommend:
```nix
  name = "cppclean-unstable-${version}";
  version = "2018-05-12";
```
