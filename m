From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sun, 18 Aug 2019 07:26:23 +0000
Message-ID: <66730.rc314971716@nixpkgs.nixlore.dev>
In-Reply-To: <66730.rc314929797@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.rc314929797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314971716
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig, libiconv, darwin }:

Right now, in majority cases we import the entire darwin, but maybe @aanderse has a valid point and we should inherit the frameworks instead.
