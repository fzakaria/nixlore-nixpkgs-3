From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Sun, 19 Sep 2021 09:32:15 +0000
Message-ID: <55276.c922443769@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-922443769
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think nss modules from a different distro would work at all same reason, unless one uses LD_LIBRARY_PATH, which causes different issues. On the other hand having a path in the nix store would allow to building something similar like https://github.com/guibou/nixGL without root permissions. This would be always explicit however if there is nothing that creates `/nix/var/nix/profiles/system` than it would not be used. The same logic also applies to `/run/glibc-nss-modules/` btw except that one needs to own an additional directory.
