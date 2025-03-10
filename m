From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Mon, 10 Mar 2025 16:56:52 +0000
Message-ID: <31414.c2711244919@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-2711244919
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still relevant and (time permitting) I'd like to revive this PR.

@Ericson2314 in terms of how this would look on current `master`, any advice? I started by trying to apply the spirit of the changes each commit contains, but I'm not sure what some of the changes should look like post #26805.

For example, what should https://github.com/NixOS/nixpkgs/pull/31414/commits/229eed32411b2d680757df437073a818a080c0ce look like since https://github.com/NixOS/nixpkgs/pull/26805/commits/3a50395ef226259694689da92b2fd636476abc67? That is, I'm not sure what the offsets are for the wrapper and scripts relative to the consumers.

Additionally, I see a lot of interpolation of derivations into store paths in various strings -- is this a concern with respect to splicing? I know that `mkDerivation` includes code to handle retrieving packages from the correct package set when they are in dependency arrays, but I don't think that applies to the various string arguments passed to `mkDerivation` (nor could it, I suppose).
