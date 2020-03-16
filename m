From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Mon, 16 Mar 2020 22:32:04 +0000
Message-ID: <82317.rc393346610@nixpkgs.nixlore.dev>
In-Reply-To: <82317.rc392543423@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev> <82317.rc392543423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#discussion_r393346610
X-GitHub-Login: cpages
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

The file is still there from what I see, with no recent changes:
https://github.com/xbmc/xbmc/blob/Leia/xbmc/platform/linux/LinuxTimezone.cpp
I think you removed the wrong patch. The one that's no longer needed is the one in patches attr, as the comment suggests
