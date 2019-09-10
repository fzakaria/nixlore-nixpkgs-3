From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 9.1.1 -> 10.0.1
Date: Tue, 10 Sep 2019 18:47:54 +0000
Message-ID: <68403.rc322905191@nixpkgs.nixlore.dev>
In-Reply-To: <68403.rc322757864@nixpkgs.nixlore.dev>
References: <68403@nixpkgs.nixlore.dev> <68403.rc322757864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68403#discussion_r322905191
X-GitHub-Login: lilyball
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

They're not default on tokei's end. I don't really know why you wouldn't want them; they do introduce new dependencies. I did notice `serde_json` is in the dependency tree even without the feature on, though I don't know if it's the same version or if the feature compiles it twice.

I guess I should do a compilation time comparison between the two, and unless it's atrocious, then I can remove the flags and just default them to on because these don't pull in external dependencies or anything.
