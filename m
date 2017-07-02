From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 17:12:31 +0000
Message-ID: <27006.rc125187939@nixpkgs.nixlore.dev>
In-Reply-To: <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125187939
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/cli.nix b/pkgs/applications/science/programming/scyther/cli.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, cmake, glibc, makeWrapper, fetchFromGitHub, flex, bison, source }:
> +stdenv.mkDerivation { 
> +  name = "scyther-cli-${source.rev}";
> +  src = source;
> +  preConfigure = ''
> +    cd src
> +    # Since we're not in a git dir, the normal command this project uses to create this file wouldn't work

This works until the moment it doesn't. Please add some kind of assertion checking that upstream didn't change their method of producing this string in a couple of versions.
