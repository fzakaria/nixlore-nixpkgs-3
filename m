From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 01:47:42 +0000
Message-ID: <24838.c293754225@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293754225
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that converting xib to nib is the main thing. Storyboards may also be includes and they're basically just a wrapper around a bunch of .xib's. That part involves linking and compiling but that shouldn't be a big deal.

You're going to have the same problem with ibtool.py though where it just works with CocoaTouch. I've been looking at the format of .nib's and it's not very well documented. They look like they're just binary plists encoded as nskeyedarchive.
