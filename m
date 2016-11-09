From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: init at 2016.11.16
Date: Wed, 09 Nov 2016 15:51:07 +0000
Message-ID: <20263.rc87218531@nixpkgs.nixlore.dev>
In-Reply-To: <20263@nixpkgs.nixlore.dev>
References: <20263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20263#discussion_r87218531
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bloaty/default.nix b/pkgs/tools/misc/bloaty/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, binutils, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2016.11.07";
> +  name = "bloaty-${version}";
> +
> +  src = fetchgit {

Prefer `fetchFromGitHub` over `fetchgit`
