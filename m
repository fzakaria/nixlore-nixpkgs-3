From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 09:45:40 +0000
Message-ID: <16752.c232308332@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232308332
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the "mksdcard" error before. It was gone after converting to FHS. I have now cleared my state files and it's coming back. Should be fixable, I'll track it down.

Same for "libz", I included zlib specifically for that. Can't reproduce it yet because of the "mksdcard" problem, but again should be fixable.

I gave up on the existing android-studio package after seeing a startup dialog without text (screenshot below) and the issues linked from the top comment.

![screenshot from 2016-07-13 16 46 13](https://cloud.githubusercontent.com/assets/627831/16797265/5558dc4e-4919-11e6-9b2a-22fc9474737e.png)

As for android-studio and/or android-studio-fhs, there are many ways to reason about it, but I think the most practical way is, what's the capacity of the community? From easiest to hardest:
1. Package the binaries and their dependencies, let the application handle its own state files. This is what we see with e.g. Chromium. Nixpkgs doesn't try to handle Chromium plugins.
2. Package the application with a declarative set of plugins. `emacsWithPackages` is an example. A considerable level of application support, as well as gluing from Nixpkgs, is needed. This is admittedly a bad example, as Emacs also support (1). I don't know if we have a package that supports (2) without supporting (1).
3. Support both of the above e.g. `emacs` and `emacsWithPackages`. Of course this comes with some maintenance overhead.

It seems like we have some form of (2), which nobody uses (that's the impression I have after going through all the android-studio issues, though I'm happy to be corrected). Does it make sense to admit we don't have the bandwidth, and try to at least make (1) work?
