From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Tue, 11 Nov 2014 10:11:42 +0000
Message-ID: <3548.c62526782@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-62526782
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: sorry for the delay, real world intervened.  Are you still interested in having two more stages and therefore having a libgcc_s.so.1 which is not hacky in the sense that it is correctly rebuild from the same version as the stdenv GCC?  I basically have the patch ready, just have to add the final touches before proposing them.  Also, this way we were to have a Glibc that is actually built with the same version of the GCC, not by the bootstrap GCC.  I could post this for review by say end of November if there is interest.

The stdenv build times increased by ~10-15 minutes the last time I measured, so it was way less then what we won with the recent improvements around stdenv.

If course this would only apply to the linux platform where we rebuild everything from scratch.

Sorry again for disappearing.
