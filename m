From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch-extras: init at 0.2
Date: Fri, 10 Feb 2017 06:14:50 +0000
Message-ID: <22166.rc100476606@nixpkgs.nixlore.dev>
In-Reply-To: <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
References: <22166@nixpkgs.nixlore.dev> <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22166#discussion_r100476606
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, pkgs, fetchFromGitHub, pkgconfig, postgresql }:

Please do not pass in all of `pkgs`; only stuff that's actually used.
