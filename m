From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Preserve generation inputs
Date: Sun, 17 Aug 2014 16:03:58 +0000
Message-ID: <3646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3646
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I do `nixos-rebuild switch`, it creates a new generation of the system, and lets me roll back to an old generation. That's great, but if I have a long list of generations, it would be really nice to be able to ask nix "what changed between generations 4 and 5?" and get a meaningful diff of the configuration.nix and its dependencies that fed into it.

I don't think configuration.nix is currently getting "snapshotted" with `nixos-rebuild` calls, and @edolstra says it could be pretty expensive to preserve all inputs, but perhaps there's a nice lightweight way that this general goal could be accomplished without too much pain? Leaving this ticket here for ideas/discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3646
