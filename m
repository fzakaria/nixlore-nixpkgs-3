From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Thu, 26 Mar 2015 19:43:40 +0000
Message-ID: <6952.c86687654@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-86687654
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. I like crosstool-NG. I don't think anyone has packaged it before, in any package system :-)

It looks to me like ct-ng isn't fully wrapped. Is that intended? You don't want it to be installable/useable directly with nix-env -i crosstool-ng?

IMHO, it'd be nice to split this PR in two commits. One that adds crosstool-ng and another that adds the toolchains. Well, at least if ct-ng is supposed to be installable by itself. If not, I understand the one-commit approach.

I originally thought of crosstool-NG as something quite foreign (or incompatible) with nix, so to see that you build toolchains with it, in nix, was a bit of a surprise. Now that I've thought about it, it makes more sense: If you have gotten so far as to create a good toolchain, you'd probably want it to be documented and repeatable (i.e. build it with nix).

I'm less sure about the usefulness of the predefined crosstool-NG toolchains. It seems to me that there are so many ways to build the toolchains (configuration variations) that the current set is rather arbitrary...

I don't really have anything to add regarding your questions. Possibly someone else can comment on whether to add those utility functions to `lib`.
