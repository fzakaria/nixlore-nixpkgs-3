From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2019-06-13
Date: Thu, 11 Jul 2019 10:14:46 +0000
Message-ID: <64609.rc302467788@nixpkgs.nixlore.dev>
In-Reply-To: <64609.rc302395313@nixpkgs.nixlore.dev>
References: <64609@nixpkgs.nixlore.dev> <64609.rc302395313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64609#discussion_r302467788
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoModule, fetchurl }:
> +
> +buildGoModule rec {
> +  name = "cordless-${version}";
> +  version = "2019-06-13";
> +
> +  src = fetchurl {

`fetchFromGitHub` is better to use when you don't rely on a release tarball because nix can do some sort of caching that it can't with `fetchurl`.
