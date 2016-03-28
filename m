From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 08:45:26 +0000
Message-ID: <10851.c202305744@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202305744
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> Under my plan, binary substitution is completely transparent as it is today: when I say "check for build" I mean locally and from remote binary caches.

How would you check for downloading the patched packages under the binary caches if you need the result of the non-patched builds to figure out what has to be patched, and thus the hash of the patched binaries?

By only relying on the Nix expression, this branch is capable of predicting the `outPath` of the patched packages.  Which means that we can query other computers for the patched packages, instead of query the non-patched packages and fix them locally on every computer.
