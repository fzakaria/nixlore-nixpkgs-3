From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 11:27:10 +0000
Message-ID: <60367.rc279190199@nixpkgs.nixlore.dev>
In-Reply-To: <60367.rc279189381@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.rc279189381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279190199
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch b/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch
> @@ -0,0 +1,71 @@
> [...]
> +index 21e42fd..b74c912 100644
> +--- a/Documentation/Makefile
> ++++ b/Documentation/Makefile
> +@@ -108,7 +108,9 @@ $(IMGS_INSTALL): %.png.install : %.png force
> + 
> + GUI_INSTALL = $(HTML_INSTALL) $(IMGS_INSTALL)
> + 
> +-install: $(MAN1_INSTALL) $(MAN5_INSTALL) $(GUI_INSTALL)

For the `trace-cmd` package I only want to install the man pages and not the documentation for kernelshark (`$(GUI_INSTALL)`) so I added the `install_man` target.
