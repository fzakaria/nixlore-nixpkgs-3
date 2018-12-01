From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross compilation
Date: Sat, 01 Dec 2018 07:34:19 +0000
Message-ID: <51268.rc238055602@nixpkgs.nixlore.dev>
In-Reply-To: <51268.rc238043374@nixpkgs.nixlore.dev>
References: <51268@nixpkgs.nixlore.dev> <51268.rc238043374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51268#discussion_r238055602
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/texinfo-disable-manpages.patch b/pkgs/development/tools/misc/texinfo/texinfo-disable-manpages.patch
> @@ -0,0 +1,60 @@
> +--- texinfo-6.5/man/Makefile.am	2015-11-10 00:50:56.000000000 +0200
> ++++ texinfo-6.5/man/Makefile.am	2018-11-30 09:37:33.619678388 +0300
> +@@ -22,13 +22,13 @@
> + endif
> + 
> + # These are hand-written.
> +-man_MANS += info.5 texinfo.5
> ++#man_MANS += info.5 texinfo.5

Help2man runs the program to generate the man page. See coreutils for prior art of pulling the man pages from the native version.
