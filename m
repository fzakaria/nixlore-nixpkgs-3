From: "dtulig" <dtulig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 0.6.2 -> 1.1.0
Date: Wed, 06 Dec 2017 10:25:55 +0000
Message-ID: <32251.rc155197274@nixpkgs.nixlore.dev>
In-Reply-To: <32251.rc154901073@nixpkgs.nixlore.dev>
References: <32251@nixpkgs.nixlore.dev> <32251.rc154901073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32251#discussion_r155197274
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,17 +1,18 @@
>  { fetchFromGitHub, makeWrapper, pythonPackages, stdenv }:
>  
>  pythonPackages.buildPythonApplication rec {
> -  name = "backblaze-b2-${version}";
> -  version = "0.6.2";
> +  pname = "b2";

Fair point, this came from following templates within python-modules.nix before I found backblaze-b2 as it's own package definition in tools. I'll remove the unnecessary breakout.
