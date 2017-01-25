From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 25 Jan 2017 18:54:09 +0000
Message-ID: <16654.c275198263@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275198263
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm & @teh 

The original PR was good, tested, and ready to go except that it added a separate `setcap-wrapper` Nix module to the workflow and @edolstra requested that the `setcap-wrapper` and `setuid-wrapper` modules be merged into a single module providing the "wrapper" behavior.

I have that "merged" but I was unable to test it at the time because my VM builds failed and failed in such a way that I couldn't see what the actual build error was _and_ when I attempted to use the Travis build infrastructure it failed with a truncated log. The builds also took a long time.

So, in short, merge conflicts need to be cleaned up now that 16.09 is released and the work I did needs to be built and tested. 90% of this work is already done, getting this across the finish line is really all that is left. Any help would be very much appreciated.

Additionally, while I'm thinking about it, the `setuid` C-wrapper should probably crib many of the improvements from the `setcap` C-wrapper as there were a few bugs in the original `setuid-wrapper` C code. I'm just hilariously devoid of any free-time and it really pains me this is sitting in limbo.
