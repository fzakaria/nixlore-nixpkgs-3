From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.48.2_=E2=86=92_0.49.0?=
Date: Wed, 12 Dec 2018 09:13:30 +0000
Message-ID: <51890.rc240931208@nixpkgs.nixlore.dev>
In-Reply-To: <51890.patch.414ea0a10ef9@nixpkgs.nixlore.dev>
References: <51890@nixpkgs.nixlore.dev> <51890.patch.414ea0a10ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51890#discussion_r240931208
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/fix-rpath.patch b/pkgs/development/tools/build-managers/meson/fix-rpath.patch
> @@ -1,27 +1,18 @@
>  --- a/mesonbuild/compilers/compilers.py
>  +++ b/mesonbuild/compilers/compilers.py
> -@@ -1112,6 +1112,8 @@
> -         for p in rpath_paths:
> -             if p == from_dir:
> -                 relative = '' # relpath errors out in this case
> -+            elif os.path.isabs(p):
> -+                relative = p # These can be outside of build dir.

If anyone is wondering. this behavior is now upstream.
