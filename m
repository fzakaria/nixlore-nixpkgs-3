From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Wed, 28 Feb 2018 15:46:39 +0000
Message-ID: <35543.c369281595@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-369281595
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Internally I've largely done the long-term implementation. 4 is sort of an anti-revert; I *first* rewrote stdenv/setup how it ought to be, more or less, and then added in some native-only hacks to avoid widespread breakage. 4 removes the stop gap hacks, bringing us closer to the ideal design.

Also important to know is the type of hacks in that commit I did can't readily be done with a legacy desugaring on top. If we rip the bandaid off I think we also need to fix a bunch of packages.
