From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lguf-brightness: Init at 2018-02-07
Date: Thu, 07 Feb 2019 17:47:18 +0000
Message-ID: <55406.rc254796563@nixpkgs.nixlore.dev>
In-Reply-To: <55406.patch.e7388fedc46c@nixpkgs.nixlore.dev>
References: <55406@nixpkgs.nixlore.dev> <55406.patch.e7388fedc46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55406#discussion_r254796563
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lguf-brightness/default.nix b/pkgs/misc/lguf-brightness/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, cmake, libusb, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  name = "lguf-brightness";

This should be pname instead of name, if it were to be name it would need to contain the version of the package in the form of packagename-version
