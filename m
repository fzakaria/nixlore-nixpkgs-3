From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Mon, 30 Jan 2017 14:31:28 +0000
Message-ID: <16654.c276076549@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-276076549
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra and @7c6f434c I respect and understand your desire to minimize potentially irritating and inefficient proliferation of individual binaries and that you're thinking of the many users that use NixOS. I considered this when I moved the original code, which was a carbon-copy of the setuid wrapper logic, over to the statically compiled source path solution and decided (along with other colleagues of mine) this was a less-security-risky approach.

I think the majority of possible cache-misses can be solved by ensuring CI exercises those paths (I'm also happy to work on this). This does not solve the case in which a user may have a custom configuration specifying a custom executable to be wrapped but I imagine in that case the user likely won't be bothered too much by having GCC pulled down. As a daily user and production user of NixOS I would greatly prefer to see GCC pulled in because of a security-conscious choice than not. But I also realize (unless more people chime in) I'm only about n=3 here.

Compilation of these little binaries is also light-weight because they're so small so I think build-times are negligible.

***

I thought about what you @edolstra and @7c6f434c have said this morning quite a bit and thought through my own response and it also made me think that if we can't agree on how to move forward -- then perhaps we're solving this problem the wrong way to begin with (i.e: the wrapper-based approach)?

To begin with, the wrapper-based approach is a bit of a hack-around and it is (I think) exposing NixOS to security risk because it depends heavily on us _getting the wrapper program right_ which is difficult because:
- Human error
- I can't think of all the creative ways in which someone might attack this specific component _and_
- the wrapper program(s) are, necessarily, written in C.

Is there a better design we should be considering, perhaps? One that eliminates the concerns around cache misses and still addresses my (and other people not in this thread) circumspection?

If anything, I do think this is an improvement and NixOS has sorely needed the ability to set capabilities on binaries for a long time. I've put in a lot of personal time and effort into this because I care, not just because I'm using this at work (a security company, where we do care about this stuff) but also because we're exposing our users to more risk right now than I think we probably should be. I may be too paranoid and I'd love for feedback on these thoughts.

I'm happy to discuss this and I want to do what's best for this (really great) community, I hope you understand I'm not trying to be difficult or demanding and I respect your opinion and care as a maintainer; I'll be on IRC too if you feel like this warrants a more "real time" type of communication.
