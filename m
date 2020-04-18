From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 22:46:39 +0000
Message-ID: <85418.c615968625@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615968625
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One disadvantage of removing support for `extraInitrd` immediately is that I guess it will immediately break boots of all old generations that use it as soon as you perform a rebuild, so you can't roll back if you mess up migration to initrd secrets.

The existing implementation already has that problem. The current generation's `extraInitrd` is applied to all generations. If you disable `extraInitrd` in the current generation, it gets disabled in all generations.
