From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildLocalCabal: use new cabal2nix feature
Date: Sat, 18 Oct 2014 15:04:02 +0000
Message-ID: <4583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4583
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes `buildLocalCabal` so it doesn't rely on `sed` hacks anymore. I'm not sure if we should even add cabalInstall to buildInputs by default? (The old `buildLocalCabal` did it). IMO, `buildLocalCabal` should only provide the basic expression. Users can override that to add cabalInstall if they want to nix-shell in it themselves then, but I haven't changed that for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4583
base-commit: d1ea8b39238ee316feaa4f5ac4fc546040af6de1
