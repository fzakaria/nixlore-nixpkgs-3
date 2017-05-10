From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Wed, 10 May 2017 16:26:58 +0000
Message-ID: <19117.rc115788222@nixpkgs.nixlore.dev>
In-Reply-To: <19117.rc115067662@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.rc115067662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r115788222
X-GitHub-Login: fstamour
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

Yes, the library will be compiled with the project that uses it. Yes, it is permitted. No, it's not nice.

I wanted to make a second pull request that provides at least a static library and at best a dynamically linked one. But I didn't even used that library since I added it to nixpkgs.
