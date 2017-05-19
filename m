From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 15:25:46 +0000
Message-ID: <25917.c302733611@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302733611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuild can only be caused by something in build-time closure, so it's basically the same.  I don't think valgrind itself changes a lot (or perl &ndash; the other dependency).

I'd suggest f99114e59a6d8 for the next staging iteration.  If valgrind should be changing a lot, we could refine how `valgrind-light` is created; only a few headers are needed for libdrm.
