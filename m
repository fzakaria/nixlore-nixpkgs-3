From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: libgcc_s.so.1 must be installed for pthread_cancel to work
Date: Sat, 18 May 2013 12:42:58 +0000
Message-ID: <542.c18100390@nixpkgs.nixlore.dev>
In-Reply-To: <542@nixpkgs.nixlore.dev>
References: <542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542#issuecomment-18100390
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, May 18, 2013 at 05:40:08AM -0700, Vladimír Čunát wrote:

> I think I tried to add -lgcc_s to flags, but it didn't help, maybe it's just dlopened like many others. I still don't know what to do with it, and it's good we have an issue to track it now, thanks.

Yes, it's dlopened, but "-lgcc_s" uses to trigger the set of the gcc/lib to the
elf RPATH. It my require some dontShrinkRpath or something like that (the var
that disables patchelf rpath shrinking), sometimes.
