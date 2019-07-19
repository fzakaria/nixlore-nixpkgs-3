From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Fri, 19 Jul 2019 06:42:18 +0000
Message-ID: <65000.c513112141@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-513112141
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 

First of all, thank you for testing this :)

> Ah, I had wondered whether that might be the case. Could this be documented in the description of environment.memoryAllocator.provider?

Yes. I've done a poor job communicating the potential breakage from the hardened profile, but that will be fixed in due time. To elaborate a little, the hardened defaults err on the side of breakage, with the expectation that admins will relax constraints that are unsuitable for their needs.

> I thought programs were made to use the libc allocator by there being no other allocator preloaded. Is there a file containing the libc allocator somewhere whose path I can put in LD_PRELOAD to test this suggestion?

I was thinking of adding `libc.so.6` or whatever, but I was perhaps too quick to respond here;  I'm unsure there is a way to prevent ld-so.preload from being used. What I suggested implies that symbols overridden earlier in the sequence are unaffected by later overrides (ld-so.preload is last), but on reflection that doesn't make sense, sorry.

graphene-hardened-malloc upstream suggests running apps in mount namespace with empty ld-so.preload file (or without the hardened malloc .so). Maybe firejail or somesuch could be used to do this conveniently.
 
> That Rust programs, which aren't necessarily interactive, are broken would seem to make this relevant even if the hardened allocators are intended only for non-interactive installations of NixOS, but—

Uncovering bugs is the reason why this is default-on in the hardened profile on unstable.  It likely won't make it into the upcoming release, there is just too much breakage, unfortunately. It would be good to have a tracking issue where we could collect known problems with debug output/whatever.
