From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 15:52:40 +0000
Message-ID: <86376.c628725237@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-628725237
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a breaking change to the hash parameter is made, then rather than `vendorSha256`, it should probably be renamed to (or at least additionally support) `vendorHash` with the general NixOS move to SRI-style hashes. For instance, `nixFlakes` outputs SRI hashes by default, leading to e.g. `modSha256 = "sha256-..."` (such as in [`lego`](https://github.com/NixOS/nixpkgs/blob/fb40b4b9c823d749ed75f9a8aa72d23c9a097b7a/pkgs/tools/admin/lego/default.nix#L14) before this change).

Also, as a tiny nitpick, this PR removed the (Unix-conventional) trailing newline from various files.
