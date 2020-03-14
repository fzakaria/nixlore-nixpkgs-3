From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Sat, 14 Mar 2020 01:16:36 +0000
Message-ID: <82317.rc392543423@nixpkgs.nixlore.dev>
In-Reply-To: <82317.patch.b6b89f1f0a80@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev> <82317.patch.b6b89f1f0a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#discussion_r392543423
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -223,11 +223,6 @@ in stdenv.mkDerivation {
>      # I'm guessing there is a thing waiting to time out
>      doCheck = false;
>  
> -    postPatch = ''
> -      substituteInPlace xbmc/platform/linux/LinuxTimezone.cpp \
> -        --replace 'usr/share/zoneinfo' 'etc/zoneinfo'
> -    '';
> -

Does upstream provide the proper path now?
