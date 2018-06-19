From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: fix build for !enableGnome2
Date: Tue, 19 Jun 2018 21:25:57 +0000
Message-ID: <42187.c398551499@nixpkgs.nixlore.dev>
In-Reply-To: <42187@nixpkgs.nixlore.dev>
References: <42187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42187#issuecomment-398551499
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over 100 rebuilds is rather large but I think we can squeeze this into master because most rebuilds are probably small because nothing is actually built (just uses java at runtime).

Alternatively, you can also only add `libXrandr` only if `!enableGnome2` which would prevent those rebuilds.

You are right that this probably won't semantically change anything but Nix can't know for sure so everything gets rebuilt because the `buildInputs` have changed.

I've only approved this rather than merging right away because I'd like to wait for some Java people to chime in.
