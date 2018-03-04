From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sun, 04 Mar 2018 22:30:48 +0000
Message-ID: <35513.rc172067552@nixpkgs.nixlore.dev>
In-Reply-To: <35513.rc172065724@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev> <35513.rc172065724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#discussion_r172067552
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/fix-rpath.patch b/pkgs/development/tools/build-managers/meson/fix-rpath.patch
> @@ -0,0 +1,32 @@
> +--- a/mesonbuild/compilers/compilers.py
> ++++ b/mesonbuild/compilers/compilers.py
> +@@ -846,8 +848,10 @@
> +             if paths != '':
> +                 paths += ':'
> +             paths += build_rpath
> +-        if len(paths) < len(install_rpath):
> +-            padding = 'X' * (len(install_rpath) - len(paths))

I meant the value of `$NIX_STORE` during build-time, but the `builtins.storeDir` Nix variable seems to work as well.
