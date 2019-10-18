From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross compilation
Date: Fri, 18 Oct 2019 14:20:20 +0000
Message-ID: <51268.rc336515267@nixpkgs.nixlore.dev>
In-Reply-To: <51268.rc238043083@nixpkgs.nixlore.dev>
References: <51268@nixpkgs.nixlore.dev> <51268.rc238043083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51268#discussion_r336515267
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/texinfo-cross.patch b/pkgs/development/tools/misc/texinfo/texinfo-cross.patch
> @@ -0,0 +1,29 @@
> [...]
> ++AC_PATH_PROG([HELP2MAN], [help2man])
> + 
> + AC_PROG_INSTALL
> + AC_PROG_MAKE_SET
> +@@ -212,10 +213,12 @@
> +   # env -i gives this build host configure a clean environment;
> +   # consequently, we have to re-initialize $PATH.
> +   env -i CC="$BUILD_CC" AR="$BUILD_AR" RANLIB="$BUILD_RANLIB" \

It would be better to add `NIX_BUILD_CFLAGS_COMPILE=$NIX_BUILD_CFLAGS_COMPILE` and `NIX_BUILD_LDFLAGS=$NIX_BUILD_LDFLAGS` to that list, and maybe also `LD=$BUILD_LD`.
