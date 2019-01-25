From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Fri, 25 Jan 2019 08:19:53 +0000
Message-ID: <42838.c457492261@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-457492261
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did well to check several mistakes had crept in.
The diff between hardened kernels now returns nothing \o/ (I just checked for linux_hardened).
The lib/kernels.nix isn't made public anymore and is imported just by the files needing it. 
To sum it up, the PR exposes nothing new (structuredExtraConfig is already available in nixos-unstable), it just adds an internal mechanism to merge kernel configurations.
Once this PR is merged, we need to think about what and how to expose kernel configuration to packages / user (boot.kernelConfiguration etc, might warrant an RFC).
