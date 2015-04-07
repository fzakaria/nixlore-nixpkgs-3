From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cairo: Build fails due to hash mismatch of fix-racket.diff (nixos master)
Date: Tue, 07 Apr 2015 09:30:07 +0000
Message-ID: <7229.c90482497@nixpkgs.nixlore.dev>
In-Reply-To: <7229@nixpkgs.nixlore.dev>
References: <7229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7229#issuecomment-90482497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That thing isn't weird, as the used `fetchpatch` function strips unimportant stuff from the patch to improve determinism, because some parts tend to change due to (c)git updates, etc.

I was in the process of testing a release of cairo including the patch inside, and I expect to push it to staging this week with other changes. In the meantime, you can work around it in any way you like: specify the hash it gives, drop the patch (as it's probably only significant for racket), ...
