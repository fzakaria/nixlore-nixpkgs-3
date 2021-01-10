From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 10 Jan 2021 19:40:12 +0000
Message-ID: <79370.c757531597@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-757531597
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leifhelm see https://github.com/NixOS/nixpkgs/pull/107637#issuecomment-752788529 - the raspberry-pi provided device tree overlays don't compile with the kernel-provided `dtc`, and the NixOS module doesn't have support to use other device tree compilers now.

As written in that comment, there's https://github.com/kwohlfahrt/nixpkgs/commit/7ba456e500addef74ca30f7bcefecbef1f94ae96, which could probably be upstreamed to nixpkgs and provide an alternative mechanism of compiling device tree overlays.
