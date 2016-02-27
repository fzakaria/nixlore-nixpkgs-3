From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: allow `dm-tool lock` to work properly
Date: Sat, 27 Feb 2016 12:19:13 +0000
Message-ID: <11686.c189627372@nixpkgs.nixlore.dev>
In-Reply-To: <11686@nixpkgs.nixlore.dev>
References: <11686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11686#issuecomment-189627372
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, it looks like 9be012f0d4d9b6bc by @obadz (merged in #11338) has already added the `"$@"` pass-through. It certainly looks like it was solving a related problem.

The only thing remaining in this PR is whether `${dmcfg.xserverArgs}` should remain hardcoded in the xserver-wrapper script, or if it should be put in to lightdm.conf.  I kind of feel that putting the xserverArgs in lightdm.conf makes some of the logic in the xserver-wrapper unnecessary, but since I opened this PR I've moved to gdm instead of lightdm and so I don't have the setup to test this change any more.  #11338 changed the semantics of xserverArgs so I don't have confidence in this.

I've rebased the commit and I'll leave this open for a few days if someone wants to take it up, but if there's no further activity within a week I suggest closing this PR.

As an aside, I wonder if #5038 was fixed by #11338?
