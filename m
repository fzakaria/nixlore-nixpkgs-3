From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP/RFC] update firefox on 17.09
Date: Fri, 22 Dec 2017 19:27:56 +0000
Message-ID: <32956.c353661118@nixpkgs.nixlore.dev>
In-Reply-To: <32956@nixpkgs.nixlore.dev>
References: <32956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32956#issuecomment-353661118
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seemingly managed to build rust 1.20.0 and cargo 0.22.0 from source (bootstrapping from 1.19.0 binary dist as is done for other rust versions) in a way that doesn't impact the current versions and keeps `buildRustPackage` unchanged in terms of `depsSha256` (for cases where the hash isn't broken already..). 

Before I try to test it further - would this be strongly preferred over just using binary distribution for firefox builds as it's currently done in this PR? (I'm yet to push the "build rust from source" changes).
