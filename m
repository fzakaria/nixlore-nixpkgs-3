From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: Use their crosscompilation support correctly
Date: Tue, 05 Nov 2019 05:25:32 +0000
Message-ID: <72694.c549667966@nixpkgs.nixlore.dev>
In-Reply-To: <72694@nixpkgs.nixlore.dev>
References: <72694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72694#issuecomment-549667966
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `ARCH=arm` broke the native build on armv6l. The build system is buggy and incorrectly sets `ARCH=armv6l` is it is not manually specified, breaking the build. The bug is easy to fix, so I submitted a patch upstream: https://sourceforge.net/p/gnu-efi/patches/71/
