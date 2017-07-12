From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] undaemonize: init at 2017-07-11
Date: Wed, 12 Jul 2017 11:10:46 +0000
Message-ID: <27325.rc126926335@nixpkgs.nixlore.dev>
In-Reply-To: <27325.patch.4a86fdd8a6ab@nixpkgs.nixlore.dev>
References: <27325@nixpkgs.nixlore.dev> <27325.patch.4a86fdd8a6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27325#discussion_r126926335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  name = "undaemonize";
> +  src = fetchFromGitHub {
> +    repo = "undaemonize";
> +    owner = "nickstenning";
> +    rev = "master";

add a concrete commit and no branch here. Otherwise it will break if new commits are added.
