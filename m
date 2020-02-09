From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 14:05:07 +0000
Message-ID: <79115.c583849124@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583849124
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir thanks for your reply.

I'd be fine with dropping 3c54ebb9afbfef499a5aff2de1b62634de49f56e, the `ffversion` commit (which is also why I kept it as an additional commit in the first place).

On the other hand, I wouldn't consider that single commit too complicated to revert/the variable to reintroduce once people want to add a properly maintained different flavor in nixpkgs.

Icecat isnt properly maintained (based on an unsupported ESR), SLNOS "tor-browser" suggested maintaining a fork, and Firefox 52 is [entirely insecure](https://blog.mozilla.org/addons/2017/10/03/legacy-add-on-support-on-firefox-esr/) thus doesn't belong into nixpkgs master (IMHO) - I don't currently see a firefox flavor that could be immediately added.

As you explained above, we shouldn't optimize for eventualities, so I'd propose to merge this as-is, and once there's a properly maintained patchset / tree based on a supported ESR release, I'd expect there should be no problem to revert 3c54ebb9afbfef499a5aff2de1b62634de49f56e in that PR, as well as a commit adding that new flavour.

However, if you disagree on that approach, feel free to drop 3c54ebb9afbfef499a5aff2de1b62634de49f56e now and merge, I think the most important stuff for maintainability is in the other commits.
