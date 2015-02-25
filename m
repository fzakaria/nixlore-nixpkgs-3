From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Wed, 25 Feb 2015 17:56:12 +0000
Message-ID: <6539.c76017618@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76017618
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should document and enforce non-delimited dates. Here is why...
- _Numbers don't lie_. As @edolstra pointed out, packages using non-delimited dates are more than double that of the other 2 candidates combined. This might be due to a single or a few collaborators' effort or it might be indicative of what the majority of the collaborators prefer, it doesn't matter. If we treat each of these packages as votes, the winner is very clear. We all have our personal preferences, but I think this will be the more objective decision we can make.
- _Parser friendliness_. Granted, all three versions are undoubtedly easy to parse and work with. However, non-delimited dates are by far the easiest. Once you isolate them you can cast and virtually treat them as integers without any further effort! Less code, less opportunity for silly bugs...
- _Collaborator friendliness_.  Yes, in isolation they are harder to read than the other 2 options but once you combine them with a package name (which can contain hyphens) and a file extension (which contains at least one period), I find them easier to spot (and read in that context). Combined with their parser friendliness, you can quickly convert them into any of the other 2 formats if you wish.
