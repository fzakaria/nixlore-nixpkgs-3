From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 4.0 coming soon!
Date: Fri, 10 Feb 2017 17:56:35 +0000
Message-ID: <22630.c279017038@nixpkgs.nixlore.dev>
In-Reply-To: <22630@nixpkgs.nixlore.dev>
References: <22630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22630#issuecomment-279017038
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, awesome! I agree with @corngood about the organization and code duplication getting out of hand with LLVM but wasn't sure I had enough time myself to tackle it so wasn't going to say anything O:).

But +1 for approaches in that direction and I'd be happy to help contribute best I can (I have a few abstractions locally that are maybe useful, maybe not :)) to make this happen.

On the subject of LLVM-wishlists: what do you folks think about building LLVM as one big project and splitting it up into multiple outputs?

Standalone building of LLVM projects is a bit of a low-priority in my experience, frequently breaking and just generally not being tested nearly as much as the build-all-the-things approach.

While it would be unfortunate to build too many components, we could a)make them optional even in the unified build or b)hope most people use binary caches and so only need to grab the components they are asking for anyway.

In my mind the biggest potential problem with this approach is whether we can (easily) split apart the various components in a way that works as LLVM expects and without unnecessary references/dependencies between components.

I bring this up, because in my own local build this is the approach I take as standalone building is especially unsupported when you're chasing the latest trunk and I'm building all the projects anyway :).

Thoughts? :)
