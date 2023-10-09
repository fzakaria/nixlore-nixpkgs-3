From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Mon, 09 Oct 2023 19:00:53 +0000
Message-ID: <21460.c1753505709@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-1753505709
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this a bit more, and refreshing my memory on what the module looks like:
1. if you set `enabled = false`, an appropriately named unit file is still created but is a symlink to `/dev/null`.
2. if you set `enabled = true` but neither `wantedBy` nor `requiredBy`, the service is defined but not started. It can be enabled on a per-user basis by creating the appropriate symlinks.
3. if you set `enabled = true` and also at least one of `wantedBy` or `requiredBy`, the service starts for all users.

And there are two problems here, which are kind of conflated in this bug but which, I think, are _different problems_:
- in case (2), the service cannot be mutably managed by individual users using `systemctl --user enable/disable`. (It can still be managed but you have to do the `mkdir` and `ln` commands by hand.)
- there is no _declarative_ intermediate case between (2) and (3) where you can write a nixos config that enables it for some, but not all, users.

The first problem is fixed by `[Install]` and if I can scrape together the free time, I'll try to write a patch for it. This is the capability I actually want, so that e.g. family members can enable or disable services like `syncthing` on a shared machine on a self-serve basis.

The second problem involves editing the contents of the user's home directory and thus may more properly belong to `home-manager` than `nixos`.
