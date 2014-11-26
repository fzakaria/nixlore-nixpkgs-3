From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add eid-mw: authenticate & sign with Belgian eID identity cards
Date: Wed, 26 Nov 2014 12:31:05 +0000
Message-ID: <5125.c64597710@nixpkgs.nixlore.dev>
In-Reply-To: <5125@nixpkgs.nixlore.dev>
References: <5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5125#issuecomment-64597710
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Definitely. "[A]s root" was part of a previous attempt to use /etc/pki/nssdb/, and should have been removed with the rest of that.

I'm happy to include a shell script for now. In a future where I feel far more confident with Nix (I've only been using it for 1.5 weeks!), I'd like to take a closer look at how this might be improved.

The options I see:
1) using the global NSS database in /etc/pki/nssdb/ instead of the per-user one in ~/.pki/nssdb/. Relatively easy, I suspect, once I figure out how modules work. Not sure if that's a solution for non-NixOS users, though. Not very pure, though: all browsers use the current state.
2) adding some code to the supported browserWrappers to use a well-defined NSS database location. More pure than the previous option, but it might involve patching: at least Chromium doesn't seem to have a --use-this-nssdb-too option. Maybe there's an environment variable for libnss. I really don't like patching.
3) Keep the decision in the user's hands, like it is now, and make it as easy as possible. Less work for us, and it may pleasure the paranoid to know that we're not messing around with their certificate store behind their backs.

That was a lot more than I expected to write, and might have been better as a separate issue. I'll write a helper script that's installed in the user's $PATH and implements option (3).
