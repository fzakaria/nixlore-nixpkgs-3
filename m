From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Mon, 25 Nov 2019 11:17:14 +0000
Message-ID: <73574.rc350123077@nixpkgs.nixlore.dev>
In-Reply-To: <73574.patch.2c50bd398463@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.patch.2c50bd398463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r350123077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -8,6 +8,7 @@
>  
>  , pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python3 ? null
>  , guile ? null
> +, safePaths ? [ stdenv.cc.cc.lib ]

I would still prepend gdb's own default value. At least this is how I understood it from reading the autotools configuration.

```suggestion
# $debugdir:$datadir/auto-load are whitelisted by default by GDB
, safePaths ? [ "$debugdir" "$datadir/auto-load" stdenv.cc.cc.lib ]
```

During configure step you should be able to see what the value before and after in the console output.
