From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Bazel buildtools
Date: Tue, 29 May 2018 19:11:41 +0000
Message-ID: <41194.rc191540441@nixpkgs.nixlore.dev>
In-Reply-To: <41194.r124132498@nixpkgs.nixlore.dev>
References: <41194@nixpkgs.nixlore.dev> <41194.r124132498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194#discussion_r191540441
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

Please you day of commit as version, because this can be numerical sorted (needed for nix-env) and is human-readable. `rev` then will be the sha256
