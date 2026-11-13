From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Fri, 13 Nov 2026 19:51:45 +0000
Message-ID: <585097.c6863285342@nixpkgs.nixlore.dev>
In-Reply-To: <585097@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#issuecomment-6863285342
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113195145.PWQZVlfREBu7qOTV8uHoYAt8POStkaYImkdu6u_pdAE@z>

browse does not fit opencode's plugin system, for two reasons:

1. It is not a plugin. opencode plugins are JS modules that export hook functions (tool.execute.before, file.edited, ...); @opencode/browse exports none of that — it is a standalone CLI and MCP server (plus a SKILL.md for agents that support skills). Upstream's own docs describe it as "a driver, not an agent" consumed over MCP, and it works with any MCP-capable client, not just opencode. The intended opencode integration is an MCP entry in opencode.json pointing at the browse binary, which is exactly what this package puts on PATH.

2. The plugin loader would be a worse supply chain for nixpkgs users: npm plugins are installed by opencode at runtime with Bun into ~/.cache/opencode/node_modules — an unpinned, unverified download outside the nix store. The package pins the exact tarball and the whole dependency set by hash and builds offline.

If upstream later ships an actual plugin surface for it, we can revisit; as released, the CLI/MCP-server packaging is the faithful one.
