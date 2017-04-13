From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 15:53:44 +0000
Message-ID: <23026.c293936400@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-293936400
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone following, @edolstra and I hashed out our concerns on IRC, and I'd summarize them as follows:

* @edolstra (understandably) wants the image build process to be as similar to the normal install process as possible, and this PR is my first step towards making them diverge more than they do today.
* My concern is speed, efficiency, and portability of the image build process (i.e., I want it to work in more places, and do so efficiently). I'm happy to have slight discrepancies (although I'll try to minimize them) if I can get image builds working efficiently on virtualized platforms (major examples being EC2, other cloud providers, and macOS local VMs). I too strive for the two processes to be as similar as possible but contend that "as possible" should scale back a bit if it's actively breaking the process (or making it slow to the point of being impractical) on some platforms.

I actually think that in the slightly longer term, there's a good resolution that will make `nixos-install` look more like an "image" (not literally) build rather than today's approach of making an image build look like `nixos-install`.

Until then, @edolstra has said he won't veto this PR if others think this is worthwhile. I'm going to post to the mailing list and see if we can get a sample of opinions. I know of at least a few people who have been bitten by the virtualization issues, but it'd be nice to hear more. If you have thoughts on the matter, please chime in here, either with 👍 (if you support merging this PR) or 👎 (if you don't) on this comment, and if you have thoughts to add in support of your thumb, please do.
