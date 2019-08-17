From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 17:27:04 +0000
Message-ID: <66762.c522255885@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522255885
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that really worth it? Many people will have another python3 on their system anyway.

Maybe not yet? I do however think it's worth it as a step in the right direction for smaller closures.

I also see the potential in other areas such as `dockerTools` which I personally use a lot in CI environments that are not always having a local cache, so any savings in dependency fetching is great.

> In the past "crippled" versions were removed because of the confusion they could cause.

We explicitly call it `python3Minimal` so it should be obvious that it's not what you'd want to use by default.

As a side note: `python3Minimal` clocks in at `90483408` bytes according to `nix path-info`, `perl` clocks in at `84557752`.
This makes Python a contender where it previously wasn't because of closure size concerns.
