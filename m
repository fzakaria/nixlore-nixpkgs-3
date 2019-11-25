From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Mon, 25 Nov 2019 19:48:00 +0000
Message-ID: <73574.rc350387014@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc350123077@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc350123077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r350387014
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -8,6 +8,7 @@
>  
>  , pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python3 ? null
>  , guile ? null
> +, safePaths ? [ stdenv.cc.cc.lib ]

Indeed: `configure flags: [...] --with-auto-load-safe-path=\$debugdir:\$datadir/auto-load:/nix/store/<hash>-gcc-8.3.0-lib`.
