From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.30 -> 0.32
Date: Sat, 27 May 2017 10:48:15 +0000
Message-ID: <26120.rc118818596@nixpkgs.nixlore.dev>
In-Reply-To: <26120.rc118811500@nixpkgs.nixlore.dev>
References: <26120@nixpkgs.nixlore.dev> <26120.rc118811500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26120#discussion_r118818596
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qt5ct/default.nix b/pkgs/tools/misc/qt5ct/default.nix
> @@ -1,24 +1,17 @@
> [...]
>  
> -  preConfigure = ''
> -    qmakeFlags="$qmakeFlags PLUGINDIR=$out/lib/qt5/plugins"
> -  '';
> -
> -  preFixup = ''
> -    wrapQtProgram $out/bin/qt5ct
> -  '';

I removed those lines after verifying that the application works without them.

But I am going to restore those lines. Some files are not installed without the plugin dir setup.

Sorry for the inconvenience.
