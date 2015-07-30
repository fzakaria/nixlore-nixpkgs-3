From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Thu, 30 Jul 2015 18:57:21 +0000
Message-ID: <8819.c126438644@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-126438644
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Yes, it is generated with npm2nix. It hasn't occurred to me that it was so big! :|

An alternative would be to include a shrinkwrap file (a file that includes all specific versions of the dependencies and hash node_modules in its entirety) and use `npm install` to install all packages. The downside of this method is, IF the hash changes (and it very well could), you'd have no idea which of the dependencies has changed and just have to recreate the hash.

Other than that, leaveDotGit was there for a reason, but I don't know whether it's still needed. I'll have to check when the build succeeds.

At the moment it seems the popcorntime devs have moved their opensubtitles repository, which results in faulty dependency in popcorntime-desktop (cannot find https://git.popcorntime.io/popcorntime/opensubtitles.git). I've opened an issue at popcorntime: https://git.popcorntime.io/popcorntime/desktop/issues/1447
