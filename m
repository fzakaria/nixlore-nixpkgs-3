From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: enable PGRP_PIPE when building on recent kernels as well #77055
Date: Tue, 07 Jan 2020 19:41:45 +0000
Message-ID: <77196.rc363917374@nixpkgs.nixlore.dev>
In-Reply-To: <77196@nixpkgs.nixlore.dev>
References: <77196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77196#discussion_r363917374
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/pgrp-pipe.patch b/pkgs/shells/bash/pgrp-pipe.patch
> @@ -0,0 +1,24 @@
> [...]
> +Common subdirectories: ./builtins and ../bash-4.4-fixed/builtins
> +diff -u ./configure.ac ../bash-4.4-fixed/configure.ac
> +--- ./configure.ac	2016-09-07 22:56:28.000000000 +0200
> ++++ ../bash-4.4-fixed/configure.ac	2020-01-07 09:35:59.161167922 +0100
> +@@ -1093,7 +1093,8 @@
> + lynxos*)	LOCAL_CFLAGS=-DRECYCLES_PIDS ;;
> + linux*)		LOCAL_LDFLAGS=-rdynamic		 # allow dynamic loading
> + 		case "`uname -r`" in

This is impure. Better enable this unconditionally. Could use the patch from https://lists.defectivebydesign.org/archive/html/bug-bash/2016-06/msg00059.html
