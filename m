From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Bazel buildtools
Date: Tue, 29 May 2018 21:48:54 +0000
Message-ID: <41194.rc191585151@nixpkgs.nixlore.dev>
In-Reply-To: <41194.rc191542173@nixpkgs.nixlore.dev>
References: <41194@nixpkgs.nixlore.dev> <41194.rc191542173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194#discussion_r191585151
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/buildifier/default.nix b/pkgs/development/tools/build-managers/bazel/buildifier/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "buildifier";
> +  version = "588d90030bc8054b550967aa45a8a8d170deba0b";
> +
> +  goPackagePath = "github.com/bazelbuild/buildtools";
> +  subPackages = [ "buildifier" ];

Yes, it's possible, but then it wouldn't be possible to choose the tools to instantiate individually. Is that ok?
