From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sun, 29 Jul 2018 21:47:16 +0000
Message-ID: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gnutar` treats filenames with colons as remote filenames unless the
`--force-local` flag has been set. This is probably a longer (well?)
known problem with `tar` that could trick users into downloading remote files
instead of unpacking local (potentially verified) files when they contain a
colon.

The conversation was brought up on IRC by @ivan that linked to an Debian bug
from 2005 [1].

Recently there was the very same question on the `help-tar` mailing list [2]
which didn't get much/any attention as to why this behavior is still the case.

I have created a patch (for `nixpkgs` & `gnutar`) [3] that swaps the flag from
`force-local` to `allow-remote`.

An alternative to swapping the flag is removing/disabling the feature entirely
(and potentially provide a `gnutarRemote` package with the standard behavior).
Another approach would be using an Open/FreeBSD flavored tar but that would
cause UX breakage...

Steps to reproduce the issue can be found at the end of the `help-tar` post [2].

The next steps will be deciding if anything at all should actually be done and
if so what.

This issue is here to track progress and opinions.


[1] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=290435
[2] https://lists.gnu.org/archive/html/help-tar/2018-03/msg00000.html
[3] https://github.com/andir/nixpkgs/commit/23e297be8b9e861f532e1faaa8a115c57f0b7274

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44213
