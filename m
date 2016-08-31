From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrapper activation: Approximate atomicity
Date: Wed, 31 Aug 2016 11:17:12 +0000
Message-ID: <18126.c243733832@nixpkgs.nixlore.dev>
In-Reply-To: <18126@nixpkgs.nixlore.dev>
References: <18126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18126#issuecomment-243733832
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not make `/var/setuid-wrappers` a symlink? Then it can be replaced atomically without requiring bleeding edge kernel features. Also, I've wanted to put `/var/setuid-wrappers` on a tmpfs for a long time anyway (so all other filesystems can be mounted `nosuid`), so we could just make it a symlink to somewhere on `/run` or some other tmpfs.
