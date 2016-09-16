From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Kernel_warning_about_zswap_during_boot_after_16.03_?= =?utf-8?q?=E2=86=92_16.09?=
Date: Fri, 16 Sep 2016 00:23:11 +0000
Message-ID: <18533.c247490229@nixpkgs.nixlore.dev>
In-Reply-To: <18533@nixpkgs.nixlore.dev>
References: <18533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18533#issuecomment-247490229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZSWAP needs to be compiled into the kernel -- it's not a module. So, to fix this error, we need to compile `zbud` into kernel too, and maybe make `zsmalloc` a module to save some space.
