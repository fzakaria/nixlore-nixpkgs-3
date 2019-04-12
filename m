From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Fri, 12 Apr 2019 07:37:51 +0000
Message-ID: <59293.rc274791061@nixpkgs.nixlore.dev>
In-Reply-To: <59293.rc274549035@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev> <59293.rc274549035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#discussion_r274791061
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -25,6 +27,17 @@ stdenv.mkDerivation rec {
>    buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
>      ++ optional guiSupport dbus; # D(esktop)-Bus depends on GUI support
>  
> +  patchPhase = ''

This was needed to be in the comments. All special cases code should be noted.
Indeed, but in the wrapper case, the `python` would also be preserved.
So there is a question of maybe leaving runtime dep to the user to install.

This is a Nix package manager limitation.
