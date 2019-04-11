From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 17:42:52 +0000
Message-ID: <59293.rc274549035@nixpkgs.nixlore.dev>
In-Reply-To: <59293.patch.91bb962f0adf@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev> <59293.patch.91bb962f0adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#discussion_r274549035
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

I am not really a fan of this approach.
Do we really need to *keep the patch to patch upstream code* to *delete their tests* just to add Python3 as a runtime dep?
