From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 19:33:51 +0000
Message-ID: <65085.rc305632560@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305632560
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake, bzip2, qtbase, qttools, libnova, proj, libpng, openjpeg } :
> +
> +stdenv.mkDerivation rec {
> +  version = "1.2.6.1";
> +  name = "xygrib-${version}";

`pname` does the version interpolation on it's own.
```suggestion
  pname = "xygrib";
```
