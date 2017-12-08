From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafmt: 0.6.8 -> 1.3.0
Date: Fri, 08 Dec 2017 13:17:13 +0000
Message-ID: <32442.rc155774825@nixpkgs.nixlore.dev>
In-Reply-To: <32442.patch.614a6d43a7c8@nixpkgs.nixlore.dev>
References: <32442@nixpkgs.nixlore.dev> <32442.patch.614a6d43a7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32442#discussion_r155774825
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalafmt/default.nix b/pkgs/development/tools/scalafmt/default.nix
> @@ -1,29 +1,34 @@
> -{ stdenv, fetchurl, unzip, jre }:
> +{ stdenv, jre, fetchMavenArtifact, makeWrapper, gnugrep }:
>  
> +let
> +  support = (import ./support.nix) fetchMavenArtifact;
> +  classpath = stdenv.lib.concatStringsSep ":" (map (dep: dep.jar) support.deps);

Ah good to know, but shouldn't it actually also run when only `jre` is in `buildInputs` ? Because now we needlessly depend on the whole `jdk` instead of the smaller `jre`
