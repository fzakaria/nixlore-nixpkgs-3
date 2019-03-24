From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Sun, 24 Mar 2019 05:58:12 +0000
Message-ID: <57452.c475930991@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-475930991
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThibautMarty There was a small problem with your latest version of this PR: because packages3d was an attribute given to kicad derivation unconditionally, that package would need to be instantiated before kicad could be built. I had to move those things to passthru so that they are not required unless used.

I also did bunch of other changes on my way. Let me know if you think they are usable. I did some testing on this and was able to place some symbols and footprints just fine. I was not able to render any 3d components even though files are in place.
