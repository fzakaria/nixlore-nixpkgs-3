From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Tue, 19 Nov 2019 09:22:56 +0000
Message-ID: <73741.c555410988@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-555410988
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry Yes... This is quite hard because since 1.10 is out 1.9 is now unmaintained.

And if any security related problems are found in 1.9.x, gitea won't release a 1.9.x-series release to address this. They just expect people to upgrade to latest instead.

The reasoning gitea has for this is that it's a small community project that doesn't have the resources to maintain LTS releases.

And most of nixpkgs is maintained by contributors that don't get paid either, so we don't really have the resources to do backports of patches to address certain issues.

During the 19.03 cycle we did a backport of 1.7->1.8 or something like that. Something broke with locales because it was only copied on the first start. But that has been fixed in the service. But sure, other things can show up.

I'm on the fence on this. But the maintainer requested a backport so I made a backport PR for @kolaente to review at least.
