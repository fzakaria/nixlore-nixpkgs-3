From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnulib is broken on darwin
Date: Tue, 31 May 2016 02:28:12 +0000
Message-ID: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/15694 and the related `man-db` issues.

The underlying problem is that `gnulib` has a `program_name` `extern` that basically assumes `glibc`, and other platforms (including darwin) don't provide it. [This patch](https://lists.gnu.org/archive/html/bug-gnulib/2015-02/msg00079.html) is one approach to fixing it, by making `program_name` a `#define` to a magic darwin call. I don't think the literal patch will work though, because it's in a .c file instead of a .h file, and because I think the `gnulib` source has changed since then.

The other complication is that several packages (`libpipeline` and `man-db`) bundle `gnulib` in their source tarballs, so either we have to patch them to use our fixed `gnulib` or patch them all individually.

Once we fix this, I think we should also revert https://github.com/NixOS/nixpkgs/pull/15754, as I don't think it's the correct fix for this issue (`program_name` should in principle not be `libpipeline`, even though that will fix the linkage).

cc @gilligan @LnL7 @fpletz @matthewbauer @vcunat 

In the short term, it might also just pay to switch `man = man-old` on darwin, since it was the switch to `man-db` that revealed this problem. Ultimately though we should minimize darwin-specific hackery of that sort and should stay as consistent as possible with the linux mainline, so I'd like to fix `gnulib` properly.

Things to do:
- [ ] Revive [this thread](https://lists.gnu.org/archive/html/bug-gnulib/2015-02/msg00079.html) to get upstream to fix this issue
- [ ] Meanwhile, patch `man-db` and `libpipeline`'s bundled `gnulib` to use `_NSGetArgv()`
- [x] If nobody has any time to deal with that stuff, we should at least switch `man = man-old` on darwin

Anyone want to volunteer for those tasks?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15849
