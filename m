From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: fall back to resize2fs -M if exact resize fails
Date: Fri, 07 Feb 2020 19:33:51 +0000
Message-ID: <79368.c583568655@nixpkgs.nixlore.dev>
In-Reply-To: <79368@nixpkgs.nixlore.dev>
References: <79368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79368#issuecomment-583568655
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now questioning the old code path. Shouldn't we prefer always using `-M`? Did you look it into it enough to know the drawbacks?

If it's because it would end up bigger, it *looks like* we could run it twice or thrice to get it a bit more snug, but at the expense of performance. Since we're now bzipping the resulting image, it won't affect the hydra build. The main issue we *may* have is small SD devices and small eMMCs, but that should still be under 4GiB, and certainly far under 8GiB.
