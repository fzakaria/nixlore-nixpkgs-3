From: "Xitonight" <Xitonight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: 2.34.0 -> 2.39.0
Date: Sun, 20 Dec 2026 23:36:34 +0000
Message-ID: <600090.c7896817976@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090#issuecomment-7896817976
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220233634.Dza7LPQrDkoZCi8S1JHO8XE_u8KB6cgTx_bV3UqXp0g@z>

@t-monaghan Thank you for testing and catching the macOS failures! I've updated the PR (`ce197ef78f34`) with the following fixes:

- Added `__darwinAllowLocalNetworking = true;` so `links.TestMarkdown` can bind to loopback (`127.0.0.1` / `[::1]`) inside the macOS Nix sandbox.
- Added `checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "-skip=^TestSwitchToRemoteSessionSelectsThroughHostWithAppLabel$" ];` so unsandboxed builds on machines with `Rex.app` installed also pass.
- Added `excludedPackages = [ "internal/benchchart" ];` so the internal `benchchart` dev helper isn't installed into `$out/bin`.

Re-verified with `nixpkgs-review` on `x86_64-linux`:

  ✅ 1 package built: sesh

- sesh

Could you please re-run `nixpkgs-review` on `aarch64-darwin` when you have a moment?
