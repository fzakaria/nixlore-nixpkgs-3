From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31.1 -> 0.32.1
Date: Tue, 21 Jan 2020 00:11:46 +0000
Message-ID: <75545.c576466694@nixpkgs.nixlore.dev>
In-Reply-To: <75545@nixpkgs.nixlore.dev>
References: <75545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75545#issuecomment-576466694
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg how far back do you want to go with that? They were added to match the build pattern used by 0.30.x and earlier. The potential danger in chaining builds is a machine without access to a cache for `n - 1` will be forced to build every compiler version up until the release of interest. Definitely makes sense for when there's not such a tight dependency between versions, but not sure if that's now?

P.S. I'll rebase and neaten up this scattering of commits for you prior to merge too.
