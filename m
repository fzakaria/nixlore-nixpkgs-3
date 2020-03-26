From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document new staging workflow
Date: Thu, 26 Mar 2020 14:31:42 +0000
Message-ID: <83381.c604464315@nixpkgs.nixlore.dev>
In-Reply-To: <83381@nixpkgs.nixlore.dev>
References: <83381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83381#issuecomment-604464315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, 19.09 already has (some) docs for all this: https://nixos.org/nixpkgs/manual/#submitting-changes-staging-next-branch ... so can you (anyone) be more specific about what seems missing?

Woah, wonder how I missed that. Added in https://github.com/NixOS/nixpkgs/commit/62193ec416a770925eb3bbe389a7480f76af92eb. Though I do think some things are missing because if both of you were to be unavailable the workflow to do the thing is unclear.
Like, from what I see there how are all the merges done?
I've figured out from observation that you
* merge staging into staging-next (begins staging-next process)
* pr to master
* avoid conflicts
  * merge master into staging-next
  * merge staging-next into staging
* merge staging-next into master (promote staging-next to master)

We could also document the details of the jobsets like it is in the RFC, and how is someone supposed to determine staging-next is of sufficient quality? I do understand this involves looking at hydra.

It's documented how to submit changes, but I think the workflow around it isn't.

I'm raising this because I'm getting the impression that maybe more people would like to help out getting staging-next PRs merged, so there is this concept in nixpkgs of the "regular staging-next PR".
