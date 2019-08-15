From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Thu, 15 Aug 2019 02:02:53 +0000
Message-ID: <63866.c521486263@nixpkgs.nixlore.dev>
In-Reply-To: <63866@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#issuecomment-521486263
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you tried to [upstream this patch](https://www.spinics.net/lists/alsa-devel/msg93454.html), but it looks like it was ignored. Maybe you should replace the patch with a `fetchpatch` invocation that pulls from patchwork (https://patchwork.kernel.org/patch/11028517/mbox/), if only to document that an attempt was made to upstream it?

In any case, I tested cross builds for armv6l, armv7l and aarch64 and they all succeeded. I would love to get this merged, as it is one of the few blockers for basic cross-compiled NixOS.
