From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix build on darwin
Date: Fri, 21 Feb 2020 07:39:43 +0000
Message-ID: <80635.rc382435262@nixpkgs.nixlore.dev>
In-Reply-To: <80635.patch.d1ee615f1cb4@nixpkgs.nixlore.dev>
References: <80635@nixpkgs.nixlore.dev> <80635.patch.d1ee615f1cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80635#discussion_r382435262
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -326,6 +326,29 @@ stdenv.mkDerivation rec {
> [...]
> +                  shift 2
> +                  ;;
> +              -no_uuid)
> +                  linkFlags+=( "-Wl,$1" )
> +                  shift
> +                  ;;
> +              *)
> +                  linkFlags+=( "$1" )

Same comment as https://github.com/NixOS/nixpkgs/pull/80603#discussion_r382269850.
