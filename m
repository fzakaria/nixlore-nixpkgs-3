From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: Use system ffmpeg on aarch64
Date: Mon, 20 Aug 2018 06:15:41 +0000
Message-ID: <45122.rc211149507@nixpkgs.nixlore.dev>
In-Reply-To: <45122.rc211116842@nixpkgs.nixlore.dev>
References: <45122@nixpkgs.nixlore.dev> <45122.rc211116842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45122#discussion_r211149507
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -117,7 +118,9 @@ EOF
>      fi
>     '';
>  
> -  qmakeFlags = optional enableProprietaryCodecs "-- -proprietary-codecs";

I've just noticed I also made a mistake in my addition to propagatedBuildInputs, which means ffmpeg gets added on other platforms, when it shouldn't.
