From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Tue, 19 Feb 2019 21:27:57 +0000
Message-ID: <56067.rc258237052@nixpkgs.nixlore.dev>
In-Reply-To: <56067.rc258235283@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev> <56067.rc258235283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#discussion_r258237052
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurlBoot, buildPackages
> +{ lib, stdenv, fetchurl, buildPackages

Well, I see your point, but I think uniformity of package expressions should be preferable to low-level implementation details, and `fetchurlBoot` is such an implementation detail.
