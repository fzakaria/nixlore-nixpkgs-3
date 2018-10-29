From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Mon, 29 Oct 2018 23:55:31 +0000
Message-ID: <49339.rc229138203@nixpkgs.nixlore.dev>
In-Reply-To: <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r229138203
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchgit, fetchpatch }:
> +
> +buildPythonPackage rec {
> +  pname = "zstd";
> +  version = "1.3.5.1";
> +
> +  src = fetchgit {

I can't remember, were you using `fetchPypi` initially? If you want to fetch from github, that's fine probably, but then, please, use the preferred `fetchFromGitHub` instead of `fetchgit`.
