From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 9.1.1 -> 10.0.1
Date: Tue, 10 Sep 2019 13:56:56 +0000
Message-ID: <68403.rc322757864@nixpkgs.nixlore.dev>
In-Reply-To: <68403.patch.0f34860540c3@nixpkgs.nixlore.dev>
References: <68403@nixpkgs.nixlore.dev> <68403.patch.0f34860540c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68403#discussion_r322757864
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tokei/default.nix b/pkgs/development/tools/misc/tokei/default.nix
> @@ -1,27 +1,52 @@
> -{ stdenv, fetchFromGitHub, rustPlatform, libiconv, darwin }:
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, libiconv, darwin
> +
> +# feature flags
> +# the nixpkg package set looks up values for these flags from `config.tokei`.
> +, includeJSONOutput ? false

Is there a reason to make these features optional?  Typically we build packages with all features enabled by default.
