From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Thu, 20 Sep 2018 10:56:40 +0000
Message-ID: <46152.c423140024@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-423140024
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now use `fetchpatch` to use the fix I submitted to upstream. This fixes the issue for now, we can drop this patch when bumping ZSH.

The `pathsToLink` change needs to stay though, otherwise `/share/X11/xkb` won't be in `XDG_DATA_DIRS`.
