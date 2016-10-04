From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 14:22:04 +0000
Message-ID: <19222.rc81767396@nixpkgs.nixlore.dev>
In-Reply-To: <19222.patch.f02f1a490be0@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.patch.f02f1a490be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r81767396
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/dfile.patch b/pkgs/development/tools/misc/lsof/dfile.patch
> @@ -0,0 +1,18 @@
> +--- lsof_4.89_src/dialects/darwin/libproc/dfile.c	2014-10-30 12:39:46.000000000 +0100
> ++++ lsof_4.89_src/dialects/darwin/libproc/dfile_new.c	2016-10-04 13:44:58.000000000 +0200
> +@@ -286,13 +286,13 @@
> + 
> + #if	defined(PROC_FP_GUARDED)
> + 	if (extra > 1)
> +-	    putchar(`,');

How did this ever work?
