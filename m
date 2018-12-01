From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross compilation
Date: Sat, 01 Dec 2018 00:55:01 +0000
Message-ID: <51268.rc238043083@nixpkgs.nixlore.dev>
In-Reply-To: <51268.patch.53eb13147397@nixpkgs.nixlore.dev>
References: <51268@nixpkgs.nixlore.dev> <51268.patch.53eb13147397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51268#discussion_r238043083
X-GitHub-Login: Mic92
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

How about removing `env -i` here instead?
