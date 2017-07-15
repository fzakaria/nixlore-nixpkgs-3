From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 15 Jul 2017 20:16:06 +0000
Message-ID: <27006.rc127592150@nixpkgs.nixlore.dev>
In-Reply-To: <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r127592150
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,84 @@
> +{ stdenv, lib, fetchFromGitHub, glibc, flex, bison, python27Packages, graphviz, cmake
> +, includeGUI ? false
> +, includeProtocols ? true
> +}:
> +let
> +  version = "v1.1.3";

This version string is invalid. See `builtins.parseDrvName`. A version string must begin with a digit.
