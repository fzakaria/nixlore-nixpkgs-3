From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltrace does not show function calls to selfmade shared library
Date: Tue, 28 Aug 2018 12:34:46 +0000
Message-ID: <45152.c416566986@nixpkgs.nixlore.dev>
In-Reply-To: <45152@nixpkgs.nixlore.dev>
References: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152#issuecomment-416566986
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with master you mean nixos-unstable?
> it does not work after:
> nix-channel --add https://nixos.org/channels/nixos-unstable; nix-channel --update; nix-env -iA nixos.ltrace;

No I mean master branch of this repository.  But I'd expect unstable too, just didn't check.



> Not sure if this is the same issue, but I'm throwing it out there. I once spent a lot of time wondering why ltrace "didn't work" with programs built in Nix environments. In the end I found that I had to "export hardeningDisable=all" before invoking gcc.

Ahh, good call.  Probably bind-now or something? I'll check if that was playing a role, don't remember if I was building the binary using each shell's gcc or not.  Probably since it's part of the OP's message.

**Tests a bit**

Indeed, looks like disabling hardening fixes this in my testing on 18.03.  This seems related to discussion of disabling hardening when using compilers outside of Nix since that was a frequent source of confusion.  It appears this is now how things are done (master as well as on unstable), which is why that worked.

Furthermore as expected it's particularly the 'bindnow' option that makes ltrace work/not work.

A solution is in sight! :)
