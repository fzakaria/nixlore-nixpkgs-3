From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Fri, 01 Sep 2017 16:20:49 +0000
Message-ID: <28810.c326623339@nixpkgs.nixlore.dev>
In-Reply-To: <28810@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#issuecomment-326623339
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the build failure for 7a9dxzcii40616l2dlv1vkjnkf21n501-lisp-alexandria-20170630-git on my NixOS box.  I did the following.

1. Added "nix.useSandbox = true;" to my system's configuration.nix
2. Ran "nixos-rebuild test"
3. Removed all gc roots related to my local clone of nixpkgs
4. Merged my branch with top-of-tree master
5. Built alexandria.  It built cleanly with the same hash.

Am I missing something?
