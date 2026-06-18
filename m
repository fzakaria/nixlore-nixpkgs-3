From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 13:19:25 +0000
Message-ID: <487497.c4742331256@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4742331256
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618131925.6QI5CZUidT1bf9onHGy8W6ay4Rwb4Npyoq2nQsjgIlA@z>

> How does this interact with the LD_LIBRARY_PATH shenanigans we do here: https://github.com/SaltedFishesNG/nixpkgs/blob/ff98b92150998c2ade6dc7a97d86852594a6967c/pkgs/os-specific/linux/systemd/default.nix#L860
> 
> Can this be cleaned up now?

I haven't tested it, but I don't think so.

This PR only adds systemd as a dependency of cryptsetup and changes systemd's own cryptsetup dependency to cryptsetup.override { withSystemdTokens = false; } to avoid the dependency cycle.

It doesn't address the LD_LIBRARY_PATH issue you linked, so I wouldn't expect that cleanup to be possible as a result of this PR.
