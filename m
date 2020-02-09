From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sun, 09 Feb 2020 13:40:22 +0000
Message-ID: <79532.c583846533@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583846533
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have `pkill -x dropbear` in my `boot.initrd.postMountCommands`; it'd be nice if that happened automatically.

I suppose it's also possible that the DHCP client in the initrd might be less powerful and you'd want it to run again post-stage2 (e.g. v4 vs. v6?).
