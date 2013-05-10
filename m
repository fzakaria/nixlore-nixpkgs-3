From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Fri, 10 May 2013 00:14:33 +0000
Message-ID: <310.c17697639@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17697639
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very good writeup. I also would prefer "foo."2.3" while foo still refers to the default version." It looks so much cleaner and is much more compatible with the solution that Eelco has proposed in the sense that it would be easier to move away from versionedDerivation should we find that in practice we don't need to customize merging and are ok with the replacement override strategy as offered by //. If you have time to implement this, please do so.

I have one more practical concern with multiple-version derivations(regardless of implementation): since diff doeesn't really understand what's going on, you might encounter merge conflicts when someone updates one of the versions in trunk, while you have updated another version in your branch. How often this is going to happen, only experience will tell. I don't expect it to happen very often and I'm mentioning it for completeness sake.
