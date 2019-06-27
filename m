From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Thu, 27 Jun 2019 13:04:53 +0000
Message-ID: <38808.c506337239@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-506337239
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have backported @edolstra's memory fixes to Nix `2.0.4` (because I'm still using that in one place):

https://github.com/NixOS/nix/compare/2.0.4...nh2:nh2-2.0.4-issue-1681-cherry-pick

Note this fixes the case where the machine that's _running_ `nixops` runs out of memory.
