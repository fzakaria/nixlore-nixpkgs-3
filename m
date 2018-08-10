From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Fri, 10 Aug 2018 15:39:51 +0000
Message-ID: <44632.rc209301605@nixpkgs.nixlore.dev>
In-Reply-To: <44632.rc208773949@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.rc208773949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r209301605
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/osvi.patch b/pkgs/os-specific/windows/mingw-w64/osvi.patch
> @@ -0,0 +1,11 @@
> +--- a/mingw-w64-headers/include/multimon.h
> ++++ b/mingw-w64-headers/include/multimon.h
> +@@ -127,7 +127,7 @@
> +   WINBOOL IsPlatformNT() {
> +     OSVERSIONINFOA oi = { 0 };
> + 
> +-    oi.dwOSVersionInfoSize = sizeof (osvi);

It's a bug I think. See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=863064.
