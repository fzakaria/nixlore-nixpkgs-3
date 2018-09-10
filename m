From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 10 Sep 2018 16:09:41 +0000
Message-ID: <38624.c419969319@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-419969319
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I don't think we need Hydra to provide macOS signatures in any way. I see two possible paths forward, both using local signing:

- Provide automated tooling for letting users do detached signing of paths manually. A Nix command, or something, that adds detached signatures for all the binaries in the runtime closure of a path.
- Add a `macos-signing-identity` option to Nix. Whenever a store path is realized, iff it has a trusted Nix signature, automatically perform the signing described above. The issue here is revoking Nix keys; you'd want to keep each Nix key in correspondence with a codesigning key, so they can be revoked in tandem.

The issue is that it'll prompt the user for every binary we try to sign, but we can maybe work around that with with some kind of TTL / caching.
