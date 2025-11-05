From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm` should use `allowSubstitutes = false` to avoid hitting cache.nixos.org
Date: Wed, 05 Nov 2025 15:08:32 +0000
Message-ID: <50039.c3491768336@nixpkgs.nixlore.dev>
In-Reply-To: <50039@nixpkgs.nixlore.dev>
References: <50039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50039#issuecomment-3491768336
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always pass `--option allow-substitutes false` instead. If we just pass it during the build it would mean that we probably also wouldn't try to download the VM dependencies if they're not available. We could probably split the build stage in 2 but this would be really messy, and this is a really specific use case, so in general it is easier to just pass `--option allow-substitutes false` when you know that it is going to work.
