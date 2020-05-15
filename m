From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/generic-builder.nix: Fix C lib multiple inclusions
Date: Fri, 15 May 2020 11:23:55 +0000
Message-ID: <87881.c629181629@nixpkgs.nixlore.dev>
In-Reply-To: <87881@nixpkgs.nixlore.dev>
References: <87881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87881#issuecomment-629181629
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is also a fix for this in https://github.com/NixOS/nixpkgs/pull/84985?

However, I don't understand the following things, which is part of the reason why this hasn't been fixed yet:

- What exactly is the problem here?  (I get the direct problem, using `ln -s` instead of `ln -sf`, but what is this chunk of code doing in the first place?  I can't seem to make heads or tails of the comments on this chunk of code.)
- Why does this only happen on OSX?
- How can I reproduce this locally?
- Why do we need to unprettify all package conf files?
- Why do we need to use this `$out/lib/links` directory?
- Why is https://github.com/NixOS/nixpkgs/pull/84985 so much more complicated than this PR?
