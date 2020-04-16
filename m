From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 11:48:11 +0000
Message-ID: <85368.c614603318@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614603318
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we also chown the permission of existing directories? Also the tmpfiles variant creates a subvolume on btrfs. In doubt we might remove the same functionality from `users-groups.nix`. Regarding `/srv` is there a reason we should not stick to upstream's default of choosing their location? In my experience this makes it easier for users (relying on upstream documentation) and third-party tools that make assumption where data is stored.

As a whole I think we should stick to what other Linux distribution do and stick to standards. NixOS is already a special snowflake on its own and breaks with many assumption.
