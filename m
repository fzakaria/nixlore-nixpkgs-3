From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Mon, 19 Nov 2018 12:23:34 +0000
Message-ID: <50596.rc234598794@nixpkgs.nixlore.dev>
In-Reply-To: <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r234598794
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch b/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
> @@ -0,0 +1,72 @@
> [...]
> + 
> +     for lib_suffix in ('', '64'):
> +         lib_path = os.path.join(platforms_path, 'usr/lib{}'.format(lib_suffix))
> +@@ -375,20 +379,24 @@
> +             install_sysroot, 'usr/lib{}'.format(lib_suffix))
> +         if os.path.exists(lib_path):
> +             shutil.copytree(lib_path, lib_install)
> ++            os.system('chmod -R +w "{}"'.format(install_path))

here too
