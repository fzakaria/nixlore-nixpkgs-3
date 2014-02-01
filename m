From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Sat, 01 Feb 2014 10:57:59 +0000
Message-ID: <1633.c33868722@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-33868722
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a jobset for this: http://hydra.nixos.org/jobset/nixpkgs/pr-1633

In any case, this patch seems a good idea because Nix in general doesn't preserve hard links (e.g. when installing via the binary cache). So symlinks are better. However, I imagine that there might be quite a few packages that fail to build on AFS, if it really doesn't allow cross-directory hard links.
