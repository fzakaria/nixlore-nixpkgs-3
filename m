From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Wed, 13 May 2020 10:53:01 +0000
Message-ID: <87639.c627906396@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-627906396
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Those are the two ends of the complexity spectrum, with your solution living somewhere in the middle. I think I'd favor the simplest option, configuring vim is already complicated enough.
> 
> What do you view as the “simplest”? I’m fine with whatever you think should be done and I’m happy to make those changes.


The second option, having it "just work". That means `withVimRC` just checks if there's a `mvim` executable and if there is one just wraps that one as well. No additional configuration necessary.

I'd wait until at least one other person agrees with this before implementing it though. The current implementation is also fine, but I'm very hesitant to add even more complexity to the vim configuration from a user perspective.

> I'm good with those suggestions of reusing the existing arguments in a smarter way. I think that has a bigger risk of breaking userspace if anyone out there is doing something wacky like `vimExecutableName = "something-else"` (which would've worked prior).

Yes, support renaming the executable is exactly the thing which I think should not have been added in the first place. Now it would need proper deprecation to remove though, which is out of scope for this PR.
