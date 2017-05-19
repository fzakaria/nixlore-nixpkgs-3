From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 13:34:39 +0000
Message-ID: <25917.c302704189@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302704189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect libdrm isn't the only problem there at all.  Looking at valgrind's default.supp, there are lines like `/usr/*lib*/libXaw.so*` which just won't match on nix packages.  For libdrm and other missing stuff we only need to append to valgrind's default.supp file; I thing it shouldn't be difficult to find the suppressions in libdrm's tarball and valgrind's builder can do that.

Side note: I don't think valgrind would automatically find the libdrm suppression file anyway, as they're in different prefixes.
