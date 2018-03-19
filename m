From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 06:16:28 +0000
Message-ID: <37252.c374111579@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-374111579
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, rebase onto current master after the changes in `check-meta.nix`.

@Ericson2314 I noticed you create a lot of types in `lib/system/parse.nix`. I think changing the checks to `lib.types-simple` from this pull request would improve the type errors as well as how concise these types work (after adding an `enum` type). For now I’ve stubbed the `meta.platforms` fields out with `any`.
