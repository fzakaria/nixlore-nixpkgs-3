From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Bazel buildtools
Date: Fri, 08 Jun 2018 12:55:04 +0000
Message-ID: <41194.rc194047723@nixpkgs.nixlore.dev>
In-Reply-To: <41194.rc191542173@nixpkgs.nixlore.dev>
References: <41194@nixpkgs.nixlore.dev> <41194.rc191542173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194#discussion_r194047723
X-GitHub-Login: Mic92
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

Could be solved by outputs. If someone needs this, this can be implemented on demand.
