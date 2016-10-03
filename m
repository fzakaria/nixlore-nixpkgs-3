From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Mon, 03 Oct 2016 01:38:11 +0000
Message-ID: <18861.c251011121@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-251011121
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen any indication of glvnd support in the drivers, but AMD did promise it a while back.

As for the 32-bit thing, I guess it doesn't ship with 32-bit xorg drivers, which makes the kernel module pretty useless, even if it does compile.  It could skip them, but it would just fail on xorg startup, so asserting `libsOnly` for i686 is probably best.
