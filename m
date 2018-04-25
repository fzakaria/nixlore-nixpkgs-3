From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent3: init at 3.0.1
Date: Wed, 25 Apr 2018 08:30:04 +0000
Message-ID: <39471.rc183978050@nixpkgs.nixlore.dev>
In-Reply-To: <39471.patch.202b3565ea75@nixpkgs.nixlore.dev>
References: <39471@nixpkgs.nixlore.dev> <39471.patch.202b3565ea75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39471#discussion_r183978050
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep }:
> +{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep
> +, callPackage, version, sha256, hasBootstrapScript }:

callPackage should probably be filtered out before calling this package
