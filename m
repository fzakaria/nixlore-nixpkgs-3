From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix segfault in dri_flush_front_buffer()
Date: Tue, 03 Sep 2019 13:21:43 +0000
Message-ID: <67986.rc320267793@nixpkgs.nixlore.dev>
In-Reply-To: <67986.rc320263396@nixpkgs.nixlore.dev>
References: <67986@nixpkgs.nixlore.dev> <67986.rc320263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67986#discussion_r320267793
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit zenity;
>      })
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/mutter/commit/8307c0f7ab60760de53f764e6636893733543be8.diff";

Good idea, added!
