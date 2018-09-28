From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:45:13 +0000
Message-ID: <47442.rc221240052@nixpkgs.nixlore.dev>
In-Reply-To: <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221240052
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -0,0 +1,82 @@
> +{ stdenv, fetchurl, fetchFromGitHub, cmake, ninja, pkgconfig, qt5

according to https://nixos.org/nixpkgs/manual/#sec-language-qt you should not use `qt5` as an argument but use `libsForQt5.callPackage` (or maybe a plugin qualifies as a library ?)
