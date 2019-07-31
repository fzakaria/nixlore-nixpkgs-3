From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datatable: fix darwin build
Date: Wed, 31 Jul 2019 16:37:58 +0000
Message-ID: <65613.rc309320589@nixpkgs.nixlore.dev>
In-Reply-To: <65613.patch.ffcc95acbcf0@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev> <65613.patch.ffcc95acbcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613#discussion_r309320589
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/hardcode-library-paths.patch b/pkgs/development/python-modules/datatable/hardcode-library-paths.patch
> @@ -0,0 +1,43 @@
> [...]
> +-                    log.info("Library `%s` found at %s" % (libname, fullpath))
> +-                    continue
> +-                else:
> +-                    log.fatal("Cannot locate dynamic library `%s`" % libname)
> +-            else:
> +-                log.fatal("`locate` command returned the following error:\n%s"
> +-                          % stderr.decode())
> ++        resolved = ["@libomp.dylib@", "@libc++.1.dylib@", "@libc++abi.dylib@"]

This is dangerous if they're not super valid bash variables.

Probably better to be `libomp_dylib` etc.
