From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 11:25:24 +0000
Message-ID: <32866.rc157998713@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157927275@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157927275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157998713
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +#pkgs.python3Packages.buildPythonPackage rec {
> +stdenv.mkDerivation rec {
> +  name = "orca-${version}";
> +  version = "3.26.0";
> +  # Tags in git are in the form of "ORCA_3_27_3"
> +  gittag = concatStrings [ "ORCA_" (stringAsChars (x: if x == "." then "_" else x) version) ];
> +
> +  src = fetchFromGitHub {

Done, builds, runs.
