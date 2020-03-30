From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 18:13:50 +0000
Message-ID: <83793.c606158261@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#issuecomment-606158261
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I think this is the natural and correct solution---if a big pill to swallow---for this. If we only do it when there are propagated deps, I think it will be safer, and something we can eventually do in all of nixpkgs.

> This will break packages that require the propagated-build-inputs file
in the main output. An example here are Python packages.

This is interesting. We can in fact put the file in the `out` output and it will still work. In general, I am not aware of how much "building" happen in the average python derivation vs just downloading some source---maybe it makes sense the same (deduplicated, e.g. with content-addressed derivation outputs or just hard links inside)  `out` would be referred to by different `dev` depending on what the chosen dependencies are.
