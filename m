From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Separate truely top-level code from per-bootstrapping-stage code
Date: Sat, 17 Dec 2016 19:18:36 +0000
Message-ID: <21209.c267781598@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209#issuecomment-267781598
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I like it! While yes `stage/default.nix` computes a single bootstrapping stage, that involves little more than aggregating the indices. And certainly everything else in there is an index that just happens to be used for computing a single stage—and it's better to label our "nouns" by what they are than how they are used.

I'll change this PR accordingly in a few minites, and also change the documentation in now-called `indices/default.nix` to philosophicly align.
