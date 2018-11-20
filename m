From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Tue, 20 Nov 2018 21:15:20 +0000
Message-ID: <50596.rc235171498@nixpkgs.nixlore.dev>
In-Reply-To: <50596.rc234598701@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.rc234598701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r235171498
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch b/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
> @@ -0,0 +1,72 @@
> +diff -Naur android-ndk-r18b-orig/build/tools/make_standalone_toolchain.py android-ndk-r18b/build/tools/make_standalone_toolchain.py
> +--- android-ndk-r18b-orig/build/tools/make_standalone_toolchain.py	2018-10-11 12:49:38.000000000 +0200
> ++++ android-ndk-r18b/build/tools/make_standalone_toolchain.py	2018-11-10 21:42:48.632584341 +0100
> +@@ -353,7 +353,9 @@
> +                      platforms_path, host_tag):
> +     """Create a standalone toolchain."""
> +     copy_directory_contents(gcc_path, install_path)
> ++    os.system('chmod -R +w "{}"'.format(install_path))

I just simplified this patch. Originally, I stole the patch from somebody else, but I think it won't harm to get rid of code duplication.
