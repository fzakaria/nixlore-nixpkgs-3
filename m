From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.09 channel is not updating
Date: Sun, 12 Feb 2017 10:22:22 +0000
Message-ID: <22699.c279208942@nixpkgs.nixlore.dev>
In-Reply-To: <22699@nixpkgs.nixlore.dev>
References: <22699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22699#issuecomment-279208942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the glibc update.  I was just about to file an issue.  There are two security fixes in the bump, which is why I backported it, but there are also many other changes, so it's not very clear whether to do this potentially disruptive update on 16.09 or not.

**Security**: the first issue only affects ARM 32-bit EABI, so I suppose we can ignore it; [the other issue](https://sourceware.org/bugzilla/show_bug.cgi?id=18784) has been known since 2015 summer, so it's probably no big deal either.
