From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: {adopt, clean-up, upd description}
Date: Tue, 24 Sep 2019 13:01:50 +0000
Message-ID: <69271.c534547599@nixpkgs.nixlore.dev>
In-Reply-To: <69271@nixpkgs.nixlore.dev>
References: <69271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69271#issuecomment-534547599
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, if you can believe it, I with Hoeg already talked and tested it in https://github.com/NixOS/nixpkgs/pull/69046. Hoeg asked to make cosmetic changes, those changes triggered a rebuild of package, and since that - also a sub-graph, including all versions of `ImageMagic` which have big numbers of successors.

There is why moved to `staging`, but while switching - I borked that thread.

P.S.
I promised him to further continue work on this package. Since I took on responsibility of maintaining - I would separate {`lib`, `bin`}, by creating the real `dvjulibre` library package (which does not exist in `nixpkgs` at the moment), and then go through the dependencies and look which require `bin`s, and which can benefit from `lib`, and which require both. But that is a relatively big question, so I am separating concerns. I ask to merge this cosmetics first.
