From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Thu, 08 Oct 2015 15:52:44 +0000
Message-ID: <10176.c146586188@nixpkgs.nixlore.dev>
In-Reply-To: <10176@nixpkgs.nixlore.dev>
References: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176#issuecomment-146586188
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra is there a better alternative?

This use of `builtins.currentTime` is essentially a hack to mark the computed hash as impure, so nix will recompute it every time. Without this step, nix is too clever and skips rebuilding the local package because the the source directory is the only other input and it is invariant.

Is there a way to mark expressions as impure? That's what we really want to do for the hash computation.
