From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Tue, 26 Mar 2019 21:25:05 +0000
Message-ID: <58362.rc269322070@nixpkgs.nixlore.dev>
In-Reply-To: <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r269322070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, zlib, perl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "4.8.1";
> +  name = "cd-hit-${version}";

You can just use `pname = "cd-hit"`, `mkDerivation` will add the version.
