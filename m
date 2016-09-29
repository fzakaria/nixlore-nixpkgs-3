From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 12:49:40 +0000
Message-ID: <19073.rc81127870@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81127870
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> +{sbt,stdenv, fetchgit,jdk, makeWrapper}:
> +
> +with stdenv.lib;
> + stdenv.mkDerivation {
> +    name = "bge";
> +
> +    meta = {
> +     description = "Bitcoin Graph Explorer is a blockchain analysis server";

Please consult the guidelines wrt meta information. For example, the package name should be omitted from the short description.
