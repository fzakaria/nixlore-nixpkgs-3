From: "0paIescent" <0paIescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: expose the neovim-unwrapped manpage
Date: Sat, 16 May 2020 15:28:31 +0000
Message-ID: <87929.c629663425@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929#issuecomment-629663425
X-GitHub-Login: 0paIescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had thought about that as well, I don't think `symlinkJoin` would be the best solution since the binary gets built from `makeWrapper`, and share is the only other folder involved. I don't see why `/share/{locale,man,nvim,pixmaps}` couldn't be symlinked, and if not on darwin then symlink and subtitute the desktop file.

I'll submit another PR to add that, but since that PR will just update what gets pushed in this one, should I just close this one and submit the other to avoid a useless commit?
