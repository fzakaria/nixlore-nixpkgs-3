From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm: fix patch hashes
Date: Fri, 21 Aug 2015 10:49:26 +0000
Message-ID: <9381.c133371686@nixpkgs.nixlore.dev>
In-Reply-To: <9381@nixpkgs.nixlore.dev>
References: <9381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9381#issuecomment-133371686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But `fetchpatch` changes the files to clean sources of non-determinism. @abbradar: assuming you determined the hashes by `nix-prefetch-url` before your commit, they were always wrong (i.e. noone else would succeed unless using `nix-prefetch-url` on them by hand).
