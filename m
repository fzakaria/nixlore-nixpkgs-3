From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 3.3.15 -> 3.3.16, drop patch, enable parallel build
Date: Sat, 30 Sep 2017 23:54:49 +0000
Message-ID: <29971.rc142017618@nixpkgs.nixlore.dev>
In-Reply-To: <29971.patch.bc334e1599dc@nixpkgs.nixlore.dev>
References: <29971@nixpkgs.nixlore.dev> <29971.patch.bc334e1599dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29971#discussion_r142017618
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -33,12 +33,6 @@ stdenv.mkDerivation rec {
>      (if webuiSupport then "" else "--disable-webui")
>    ] ++ optional debugSupport "--enable-debug";
>  
> -  # The lrelease binary is named lrelease instead of lrelease-qt4
> -  patches = [ ./fix-lrelease.patch ];
> -
> -  # https://github.com/qbittorrent/qBittorrent/issues/1992
> -  enableParallelBuilding = false;

Parallel building is disabled by default, you have to set it to `true` to enable.
