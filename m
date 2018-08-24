From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Fri, 24 Aug 2018 22:29:06 +0000
Message-ID: <33686.c415898802@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415898802
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have, nonetheless, applied what I think is the appropriate fix; that is, if I understand the issue correctly, and the gotchas link applies for your situation.

A quick overview of the change:

 1. Only loads the gfxterm interface if `loadfont` succeeds (as gotchas link does)
 1. Loads the efi modules upfront.
 1. Adds `gfxmode=auto`

I have doubts that adding `gfxmode=auto` changes anything [as it is the default](https://www.gnu.org/software/grub/manual/grub/html_node/gfxmode.html#gfxmode).

I can see that loading `gfxterm` only if `loadfont` succeeds is more appropriate than always loading it, but the switch to `gfxterm` was already being made conditional to `loadfont` succeeding.

I, though, have hope that loading the two modules that way could change the results.

Thanks again for testing, waiting for feedback (both using with the changes, and the questions asked in the previous comment),
