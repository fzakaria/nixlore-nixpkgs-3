From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 21:27:25 +0000
Message-ID: <41252.rc191928627@nixpkgs.nixlore.dev>
In-Reply-To: <41252.rc191913584@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.rc191913584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191928627
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,45 @@
> [...]
> +{ stdenv, fetchFromGitHub, pkgconfig
>  , boost, libtorrentRasterbar, qtbase, qttools, qtsvg
>  , debugSupport ? false # Debugging
>  , guiSupport ? true, dbus_libs ? null # GUI (disable to run headless)
>  , webuiSupport ? true # WebUI
>  }:
>  
> -assert guiSupport -> (dbus_libs != null);

Yes. No way to avoid assertion here.

Reverted.
