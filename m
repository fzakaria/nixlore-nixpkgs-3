From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 04:23:06 +0000
Message-ID: <19117.rc81443553@nixpkgs.nixlore.dev>
In-Reply-To: <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r81443553
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -0,0 +1,29 @@
> +  { stdenv, fetchgit }:
> +
> +  stdenv.mkDerivation rec {
> +    name = "linenoise-${version}";
> +    version = "git-2016-09-30";

Please use the convention `<name>-unstable-<version>` or simply `<name>-<version>`. Note that version strings must begin with a digit, everything before the first `-<digit>` is parsed as part of the name.
