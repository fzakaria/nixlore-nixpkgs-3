From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Wed, 15 Jun 2016 07:27:38 +0000
Message-ID: <15886.c226109325@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-226109325
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

> @cstrahan overlayfs is already available, in fact it's being used with `dockerTools`. Why do you want it builtin instead of installed as module?

Oh, oops. I checked `cat /proc/filesystems` and didn't see "overlay" listed, so I figured I needed to configure the kernel to support it. Hmm... I'm curious:
1. Did I just miss it? Or
2. Must one first `modprobe overlay`? Or
3. Does `mount -t overlay ...` somehow automatically load the `overlay` kernel module?
