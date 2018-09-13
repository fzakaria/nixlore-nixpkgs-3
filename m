From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 19:34:26 +0000
Message-ID: <46534.c421126140@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-421126140
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra the current transparent VM stuff unfortunately relies on someone else (e.g., Hydra) already having built the linux stuff needed, so this stuff would still be pretty helpful. Agree that the changes to support cross compilation are getting fairly large, but this seems like a pretty neat "milestone" that could help with quite a bit of stuff.

This PR also makes it pretty obvious how much copying and pasting we have between some of our compiler derivations. I've noticed it before with LLVM but sort of disappointing to see the exact same code in several different places, increasing maintenance/testing burden on anyone trying to make changes like these. Not really sure how to stop it from happening but cleaning up after the fact is generally quite hard 😦
