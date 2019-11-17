From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Sun, 17 Nov 2019 13:53:20 +0000
Message-ID: <73469.rc347137870@nixpkgs.nixlore.dev>
In-Reply-To: <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev> <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#discussion_r347137870
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ensmallen/default.nix b/pkgs/development/libraries/ensmallen/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, armadillo, cmake, fetchFromGitHub, openmp ? null, enableOpenMP ? false }:

```suggestion
{ stdenv, lib, armadillo, cmake, fetchFromGitHub, openmp ? null, enableOpenMP ? false }:
assert enableOpenMP -> openmp != null;
```
