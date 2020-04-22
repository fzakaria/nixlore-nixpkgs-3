From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Wed, 22 Apr 2020 13:04:17 +0000
Message-ID: <85698.rc412963274@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412963274
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/nml.nix b/pkgs/games/openttd/nml.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchhg, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "nml";
> +  version = "0.4.5";
> +
> +  src = fetchhg {
> +    url = "https://hg.openttdcoop.org/nml";

According to https://dev.openttdcoop.org/news/93 the repo has moved to Github. Please use `fetchFromGitHub` like in the other package.
