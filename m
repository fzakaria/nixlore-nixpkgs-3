From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd can't boot system without video out (stage-1-init dies)
Date: Tue, 16 Aug 2016 02:29:38 +0000
Message-ID: <17765.c239985304@nixpkgs.nixlore.dev>
In-Reply-To: <17765@nixpkgs.nixlore.dev>
References: <17765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17765#issuecomment-239985304
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is almost certainly something in the kernel configuration, since everything works fine over serial on ARMv6 and ARMv7 simply by passing `console=ttyS0,115200n8` or the like.

My guess would go to `devtmpfs` not being enabled.
