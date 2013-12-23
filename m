From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard stopped working in init ramdisk
Date: Mon, 23 Dec 2013 19:08:28 +0000
Message-ID: <1405.c31137725@nixpkgs.nixlore.dev>
In-Reply-To: <1405@nixpkgs.nixlore.dev>
References: <1405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1405#issuecomment-31137725
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 23, 2013 at 11:04:41AM -0800, Peter Simons wrote:

> @viric, is it possible that commit 987515e0ced5f9a306ed5f92602f7dd269a2767e has something to do with this?
> 
> My system works just fine in revision 9131b45db45c2a2807f92a52f6cb23ea59c22578, but at some point after that it broke.

I experienced the same. I imagine some kernel put the atkbd into module instead
of into kernel. And then we need that in initrd. (I _imagine_ that, I didn't
check).

But having atkbd, my notebook works.

And it seems I really pushed the things, that I said I didn't some minutes ago.
152da7671cf659a403e5d561ca1bc69940a7e90d
