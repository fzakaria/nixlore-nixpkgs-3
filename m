From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miller: 5.4.0 -> 5.5.0
Date: Mon, 02 Sep 2019 22:17:19 +0000
Message-ID: <67963.rc320051071@nixpkgs.nixlore.dev>
In-Reply-To: <67963.patch.36c72f3632e2@nixpkgs.nixlore.dev>
References: <67963@nixpkgs.nixlore.dev> <67963.patch.36c72f3632e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67963#discussion_r320051071
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/miller/default.nix b/pkgs/tools/text/miller/default.nix
> @@ -1,15 +1,13 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, flex, libtool }:
> +{ stdenv, fetchurl, autoreconfHook, flex, libtool }:

Why are you switching away from `fetchFromGitHub`? I see the release tag got changed to have a "v" at the beginning. You can address this with `rev = "v${version};`.
