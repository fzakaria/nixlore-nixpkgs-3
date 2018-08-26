From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Sun, 26 Aug 2018 15:57:24 +0000
Message-ID: <37693.c416048922@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-416048922
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was asked to re-consider this issue. I am fine with the minimal version being 1.11 for 18.09, but there have been multiple occasions questioning the value of still keeping 1.11 around as the minimal version.

I think the only fully thought-of argument *for* keeping 1.11 around for 18.09 is nix#2016. This may not be important enough to warrant keeping 1.11 compatibility for 18.09.

I have been told [by @dezgeg](https://logs.nix.samueldr.com/nixos-dev/2018-08-26#1513667;) that there already are some parts of nixpkgs that won't build with 1.11.

> &lt;Dezgeg> huh, I thought we don't, given that many things (like building ISO images or nixos tests) require nix 2.0

Ripping the band-aid right now at the edge of the branch-off would, though, make it so that 18.09 has almost no 2.x specific features in, but ensures going forward 19.03 *can* use everything freely. Merging this will also bring out the users affected by such change, making them known values (if any) instead of theoretical figures.

Assuming this doesn't get merged by branch-off, I nominate this PR as being within the first merged to master right after making the release-18.09 branch.

@vcunat, and @edolstra, could you both give your opinion and judgement? I won't personally merge this before the branch-off (unless told to by one of you), but agree and support the decision of any of you two to merge this.

* * *

### EDIT

Oh, a new development, don't keep from wanting to merge because of this, but we'll need to coordinate with @grahamc to update the ofborg fleet before pressing merge; if only to keep ofborg from needlessly failing a couple PRs. You know how to cooperate with him if you want to do it, or otherwise I can, too, and then merge. (Graham assured me it's only a small change, and will be quick.)
