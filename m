From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpxpy: init at 1.3.5
Date: Sun, 12 Jan 2020 02:12:43 +0000
Message-ID: <76627.rc365552825@nixpkgs.nixlore.dev>
In-Reply-To: <76627.patch.d158dcb51c86@nixpkgs.nixlore.dev>
References: <76627@nixpkgs.nixlore.dev> <76627.patch.d158dcb51c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76627#discussion_r365552825
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpxpy/default.nix b/pkgs/development/python-modules/gpxpy/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, buildPythonApplication, python, lxml }:
> +
> +buildPythonApplication rec {

oops, didn't see this earlier, this should be buildPythonPackage if it's in python-modules
```suggestion
buildPythonPackage rec {
```

buildPythonApplication is meant for exporting executables such as ansible
