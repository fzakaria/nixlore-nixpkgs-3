From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 09:42:46 +0000
Message-ID: <41723.rc194251404@nixpkgs.nixlore.dev>
In-Reply-To: <41723.patch.f78ca4715b39@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev> <41723.patch.f78ca4715b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#discussion_r194251404
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volume-key/default.nix b/pkgs/development/libraries/volume-key/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchgit, fetchpatch, autoreconfHook, pkgconfig, gettext, python2

python2: this is inconsistent with libblockdev above, which uses python3 and depends on volume_key. Please use python3 here if supported.
