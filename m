From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added tmuxinator (using bundlerEnv)
Date: Sat, 21 Feb 2015 04:02:45 +0000
Message-ID: <6491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6491
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first package using bundlerEnv. tmuxinator was already part of rubyLibs before rubyLibs was removed.

My only issue with my derivation is that it pulls /bin/thor into the PATH, which is evidenced by this output from nix-env:
https://gist.github.com/auntieNeo/0bf4dd0468d2c3ad3a65

Which also implies that the bundix derivation has the exact same problem. Maybe there's a simple fix I can do in my derivation, but if it's a problem with bundlerEnv then I might file a separate bug report.

@cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6491
base-commit: 1aed33f68b055180d0d52ff04699b0ca0ab05257
