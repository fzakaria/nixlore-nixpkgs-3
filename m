From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Wed, 09 Oct 2019 11:35:38 +0000
Message-ID: <70403.rc332963782@nixpkgs.nixlore.dev>
In-Reply-To: <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev> <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#discussion_r332963782
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, cmake, pkg-config, gettext, libcsptr, dyncall
> +, nanomsg, python37Packages }:
> +
> +stdenv.mkDerivation rec {
> +  name = "boxfort";

You should use `pname` and specify `unstable-2019-09-19` as a version so as to follow Nix naming conventions.
