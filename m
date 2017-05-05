From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Fri, 05 May 2017 19:06:03 +0000
Message-ID: <19117.rc115067662@nixpkgs.nixlore.dev>
In-Reply-To: <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r115067662
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/create-pkg-config-file.sh b/pkgs/development/libraries/linenoise/create-pkg-config-file.sh
> @@ -0,0 +1,13 @@
> [...]
> +libdir=\${exec_prefix}/lib
> +includedir=\${prefix}/include
> +
> +Name: linenoise
> +Description: A minimal, zero-config, BSD licensed, readline replacement.
> +Requires:
> +Version: 1.0.10
> +Cflags: -I\${includedir}/ \${prefix}/src/linenoise.c

Having a C source in `Cflags` strikes me as odd. Is that even allowed? Wouldn't this lead to linenoise.c being compiled into every compilation unit that uses the Cflags from linenoise.pc?
