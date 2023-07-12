From: "stuv" <stuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Wed, 12 Jul 2023 05:58:47 +0000
Message-ID: <54506.c1631896358@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-1631896358
X-GitHub-Login: stuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz Does it still support the framebuffer? It seems to set the GTK3 as the default.

When I try to build `netsurf.browser.override { uilib="framebuffer"; }`, I get the following error:

```
/nix/store/dx8hynidprz3kf4ngcjipnwaxp6h229f-binutils-2.40/bin/ld: build/Linux-framebuffer/frontends_framebuffer_font_internal.o:/build/netsurf-3.10/build/Linux-framebuffer/font-ns-sans.h:29: multiple definition of `fb_regular_sections'; build/Linux-framebuffer/build_Linux-framebuffer_font-ns-sans.o:/build/netsurf-3.10/build/Linux-framebuffer/font-ns-sans.c:1348: first defined here
collect2: error: ld returned 1 exit status
make: *** [Makefile:715: nsfb] Error 1
```
