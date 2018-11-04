From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 04 Nov 2018 13:13:39 +0000
Message-ID: <49742.c435668568@nixpkgs.nixlore.dev>
In-Reply-To: <49742@nixpkgs.nixlore.dev>
References: <49742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49742#issuecomment-435668568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes... the RFC isn't really finished.  I do want that, but I'm just slow and want too many things anyway.

There are some nitpicks around branch naming, then I suspect we'd best unify expressions (and attributes) for nixpkgs and nixos jobsets (as now you're either without NixOS tests or without Darwin), and have some small set ran automatically on staging (using current naming).  ATM the `nixpkgs/staging` jobset only evaluates on demand &ndash; which I did a couple days ago due to Hydra being relatively idle (the jobset has low amount of scheduling shares anyway).

BTW, you apparently noticed that I picked some medium-rebuild changes directly to master, hoping to fix the channel relatively fast.  At a quick look it appeared that `staging-next` might need more rebuilds and perhaps even some stabilization.
