From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpipeline fails to build on OSX
Date: Mon, 30 May 2016 23:56:18 +0000
Message-ID: <15694.c222567108@nixpkgs.nixlore.dev>
In-Reply-To: <15694@nixpkgs.nixlore.dev>
References: <15694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15694#issuecomment-222567108
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect and found that this was caused by @vcunat's commit b9df4311dc1f50253ec86be6b7908fa620070ffd which switched the default `man` provider to `man-db`, which I'm guessing has never worked on darwin. For now I'd like to switch it back. Any objections? I'm also not convinced that @gilligan's patch for `libpipeline` is the right approach, since it seems like a bug in `gnulib`. Unfortunately, these packages seem to all bundle gnulib in their source, so we can't just patch it in a single place, but I would ideally like to aim for a reusable patch.
