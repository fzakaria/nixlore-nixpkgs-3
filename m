From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] darwin-frameworks: remove CF references
Date: Mon, 17 Jun 2019 21:33:33 +0000
Message-ID: <63381.c502859438@nixpkgs.nixlore.dev>
In-Reply-To: <63381@nixpkgs.nixlore.dev>
References: <63381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63381#issuecomment-502859438
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC those were these just to make it clear which frameworks actually use CoreFoundation directly. I agree that it's probably not too useful anymore.

I would support removing the SDK frameworks altogether and replace them with a catch-all "apple_sdk" dependency (that also depends on cf-private). This makes things less granular, but also makes things much more convenient. Most things that use one framework end up using a lot more. But it's maybe not worth the trouble, right now.

Besides the cf-private thing, this looks okay.
