From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Sat, 14 Nov 2026 21:34:16 +0000
Message-ID: <574920.c6884540237@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-6884540237
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114213416._rM3cXRSLiqKDg9yILyqpe0EtIAeCR7yVgBF8ZzK_KI@z>

The signatures can be generated using `openssl pkeyutl -sign -inkey ${cfg.settings.pluginSigningKeyFile} -out - -rawin -in ${plugin.package.outPath}/index.js | openssl enc -base64`.
However it is not possible to do this at build-time because the signing key is not in the nix store.
I asked in the matrix room and we could have a read-write plugin dir with the current declarative stuff being copied over when the service starts and the signatures being generated then (by Nix).

One thing we’d need to consider is when the plugins are mutated through Bulwark (e.g. when adding a plugin manually) and then wiped. That would need a flag in Bulwark to prevent it from writing to the directory (I don’t know if `ADMIN_CONFIG_READONLY` also protects plugins).
