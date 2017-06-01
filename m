From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnupg agent module: Added extra and browser sockets to GnuPG agent, and added dirmngr, also made SSH support false by default due to programs.ssh.startAgent defaulting to true
Date: Thu, 01 Jun 2017 06:58:42 +0000
Message-ID: <26295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26295
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned gnupgs source code to lookup how they are doing systemd integration and ported it to the new gnupg.nix program module.

I had a variation of this already running on my desktop nixos.

@fpletz I changed ssh support to default to false because the ssh start agent defaults to true, I think it would be a better UX if enabling GPG agent doesn't automatically require ssh support and thus result in a nixos rebuild error. Happy to change it back though if you really want it that way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26295
base-commit: 758864a0402da89ebdfa725fcda2a4a1d41402b4
