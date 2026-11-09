From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Mon, 09 Nov 2026 01:18:03 +0000
Message-ID: <574920.c6729946984@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-6729946984
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109011803.K8ACeNZCtgwLfQlJQMVWScE3m7AqWTxF-756nWBJq9U@z>

I tried out this PR for my Bulwark deployment and had a couple issues getting plugins to work. I had to do two additional things to get them working:
- Set `pluginSigningKeyFile` in `settings` to a PEM PKCS#8 Ed25519 private key
- Build bulwark with `node scripts/build-plugin-sandbox.mjs` so the needed plugin-sandboxing is enabled.

Otherwise I had zero issues with this PR, also works great on an aarch64-linux server
