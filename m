From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 21:54:40 +0000
Message-ID: <10851.c202153477@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202153477
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused on this too. From 30,000 feet, I'd think we only need to swap out run-time dependencies on packages that are already built prior to the security update. For packages that have never been built, might as well replace all run-time and build-time deps.

My mental algorithm is: Keep the vanilla and secure fix-points around. When building a secure fix-point package, check if it's vanilla versions is built, and if so swap out the known runtime deps and use that as the official secure build. Otherwise just build normally (aka this algo is used for building of deps, so transitive (runtime of compile time) deps may be ninja'd as appropriate).
