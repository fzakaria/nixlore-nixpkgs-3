From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Mon, 19 Aug 2019 00:47:13 +0000
Message-ID: <66730.rc315011335@nixpkgs.nixlore.dev>
In-Reply-To: <66730.rc314929797@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.rc314929797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r315011335
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig, libiconv, darwin }:

I've seen both, but I personally just take `darwin`, I don't see any benefit to requiring `all-packages.nix` to do the inherit. I suppose it makes it a little easier to override the frameworks, but I can't think of any reason to override them.
