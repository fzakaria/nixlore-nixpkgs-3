From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 11:07:39 +0000
Message-ID: <60367.rc279189404@nixpkgs.nixlore.dev>
In-Reply-To: <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279189404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch b/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch
> @@ -0,0 +1,71 @@
> [...]
> ++++ b/Makefile
> +@@ -42,8 +42,8 @@ DESTDIR_SQ = '$(subst ','\'',$(DESTDIR))'
> + 
> + prefix ?= /usr/local
> + bindir_relative = bin
> +-bindir = $(prefix)/$(bindir_relative)
> +-man_dir = $(prefix)/share/man
> ++bindir ?= $(prefix)/$(bindir_relative)

Is this really necessary? The flags passed to `make` take precedence even over `=`.
