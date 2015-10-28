From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 28 Oct 2015 18:58:41 +0000
Message-ID: <7701.c151955641@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-151955641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took a bit more time... another ~150 commits pushed.

@dezgeg: most of the commits looked good to me and I cherry-picked them as they were. Thanks! (I didn't merge, as in your history there were some temporary commits of mine.) Notes for all the rest:
- 316db54ec libmng: I already had a similar commit
- e67cc1937 unbound: I already had a similar one
- 2adcffe52 syslinux: pushed to master instead
- 4ef48006f treewide xorgserver replace: added one more fix
- 8c5d0d22f xorgserver: chose a different solution that keeps `assert()`, taken from what we do with boost

I made another pass reviewing, splitting and cleaning the temporary commits. That reordered some commit pairs to an unnatural position (fixing up consequences of a _later_ commit), but I was lazy to further improve the history. I still haven't pushed some changes that were too little tested by me so far.
