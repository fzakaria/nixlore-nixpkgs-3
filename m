From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 17 Apr 2018 22:32:07 +0000
Message-ID: <37401.c382177056@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-382177056
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The names `aarch64` and `arm` are the standard names used in e.g. GNU triplets as mentioned. This is what most other distros call them. Why is that simply not good enough? Should we now start renaming `isi686` and others to something else as well? And better yet, do we do all these renames again in a couple of years when the marketing department of ARM comes up with yet another naming convention for their products or when someone else comes up with the same idea of 'all these old names and interfaces suck, let's rename them to what I think is better'?

Nix and the related projects are _tools_. Our users are expected to write their own packages for their internal company projects or whatever. And each time when the code they wrote that used to work just fine no longer works after upgrading Nixpkgs reflects badly on those tools. So renaming things around, removing or changing behaviour of existing interfaces has a cost. Therefore it follows that such changes simply should not be done if the actual benefits of the changes are miniscule compared to the pains of the code churn.
