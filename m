From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_coq=5F8=5F10:_8.10+=CE=B23_=E2=86=92_8.10.0?=
Date: Tue, 15 Oct 2019 11:05:22 +0000
Message-ID: <70642.rc334886440@nixpkgs.nixlore.dev>
In-Reply-To: <70642.patch.7b2ea70e4504@nixpkgs.nixlore.dev>
References: <70642@nixpkgs.nixlore.dev> <70642.patch.7b2ea70e4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70642#discussion_r334886440
X-GitHub-Login: Zimmi48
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

I suggest you add a comment explaining the reason. It is important given that users may be surprised that CoqIDE is not available. And this file being linked from https://nixos.org/nixos/packages.html?attr=coq_8_10&channel=nixpkgs-unstable&query=coq, it may be viewed by users more frequently than you would expect.
