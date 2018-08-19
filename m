From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: Use system ffmpeg on aarch64
Date: Sun, 19 Aug 2018 22:08:40 +0000
Message-ID: <45122.rc211116842@nixpkgs.nixlore.dev>
In-Reply-To: <45122.patch.e01c61347e5f@nixpkgs.nixlore.dev>
References: <45122@nixpkgs.nixlore.dev> <45122.patch.e01c61347e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45122#discussion_r211116842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -117,7 +118,9 @@ EOF
>      fi
>     '';
>  
> -  qmakeFlags = optional enableProprietaryCodecs "-- -proprietary-codecs";

This is causing a rebuild on other platforms (I think) because the number of list elements changes. Until we decide to use `-system-ffmpeg` on all platforms, could you change this so that it does not rebuild on other platforms?
