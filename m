From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 19:27:22 +0000
Message-ID: <49862.c1644478531@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1644478531
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where is the contract for API breakage for this stuff regarding nixpkgs?

Yes this should totally be written down at some point, actually I had an attempt in https://github.com/NixOS/rfcs/pull/33, though that would've needed a bunch more work. But not having it written down doesn't justify making any breaking changes. 

> If anything, we can start enforcing this rule when we will have proper tools to break backward compatibility on the long term.

We do have proper tools to make API changes over time: Deprecation with warnings and errors. Yeah Nixpkgs does have the occasional breakages, but that also does not justify breaking more things.

I think the only case justifying a breaking change is having good reason to believe that the number of affected users is insignificant.
