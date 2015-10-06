From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] Collection of core package updates with breaking changes
Date: Tue, 06 Oct 2015 13:25:49 +0000
Message-ID: <9543.c145855245@nixpkgs.nixlore.dev>
In-Reply-To: <9543@nixpkgs.nixlore.dev>
References: <9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9543#issuecomment-145855245
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge such major change in the future without more review / consensus. For example, you didn't address how we're going to handle the GCC ABI change, and I see you also reintroduced OpenSSH 7 without explaining how we're going to deal with the key type deprecations (401782cb678d2e28c0f7f2d40c6421624f410148). These things should also really be done in separate PRs (e.g. we already have a PR for GCC 5 - https://github.com/NixOS/nixpkgs/pull/7807).

I've reverted this (741bf840dad05cd1728481045466811ae8ae8281).
