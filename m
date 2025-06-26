From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Thu, 26 Jun 2025 16:15:19 +0000
Message-ID: <1424.c3009031239@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-3009031239
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that [even Nix itself ships statically linked busybox](https://github.com/search?q=repo%3ANixOS%2Fnix%20sandbox%20shell&type=code) `/bin/sh` to execute builds due to madness in NixOS, I've noticed this when recently implementing a fix in [snix](https://github.com/cachix/snix/pull/2).
