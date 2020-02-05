From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More sensible /run/keys behavior in NixOS
Date: Wed, 05 Feb 2020 01:10:22 +0000
Message-ID: <42344.c582193852@nixpkgs.nixlore.dev>
In-Reply-To: <42344@nixpkgs.nixlore.dev>
References: <42344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42344#issuecomment-582193852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did some digging. While assembling stage 1 and 2 scripts, the `earlyMountScript` generated already contains the `"gid=${toString config.ids.gids.keys}"` parameter. 

However, it seems like the kernel only honors this option for `tmpfs`, not `ramfs`.

I opened https://github.com/NixOS/nixpkgs/pull/79248 which removes this and uses tmpfiles to do the chgrp when necessary.
