From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 08 Oct 2014 17:18:59 +0000
Message-ID: <3661.c58393361@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58393361
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'm just not at home near the computer that has the modifications. I've described them to Joel on IRC so he might be able to paste them to you. 

At a high level:
1) my SDK package contains framework headers but not binaries, and the whole structure lacks the "Current" symlink you'll find in all framework bundles. The quick hack is to literally modify /System/Library/Frameworks in the SDK in your store to point at the Mac OS root. Ugly but it worked in my tests. The only package that cares afaik is python (uses CoreFoundation and another framework on Mac OS), but that's use by LLVM so is important
2) the clang wrapper shell script has a line looking for libgcc that looks something like $gcc/_/_/\* and then passes that into a -L to ld. I just wipe out that whole -L$basePath since it's wrong, the way I have it set up. Need to find a cleaner way but it works for now
3) you might need to pass libstdc++ to the clang configure to prevent it from passing -mmacos-min-ver 10.6 but I think I did commit that part

That's all I have off the top of my head. Good luck!

> On Oct 8, 2014, at 13:07, wmertens notifications@github.com wrote:
> 
> @copumpkin just push the modifications as "in-progress" and later on force update your branch with the proper commits?
> 
> —
> Reply to this email directly or view it on GitHub.
