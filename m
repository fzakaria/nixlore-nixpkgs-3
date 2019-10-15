From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_coq=5F8=5F10:_8.10+=CE=B23_=E2=86=92_8.10.0?=
Date: Tue, 15 Oct 2019 12:37:21 +0000
Message-ID: <70642.rc334923685@nixpkgs.nixlore.dev>
In-Reply-To: <70642.rc334886440@nixpkgs.nixlore.dev>
References: <70642@nixpkgs.nixlore.dev> <70642.rc334886440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70642#discussion_r334923685
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -7,8 +7,9 @@
>  
>  { stdenv, fetchFromGitHub, writeText, pkgconfig
>  , ocamlPackages, ncurses
> -, buildIde ? true
> +, buildIde ? !stdenv.lib.versionAtLeast version "8.10"

Done.
