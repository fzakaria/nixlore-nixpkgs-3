From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Fri, 01 Jan 2027 01:50:13 +0000
Message-ID: <563493.r6580457512@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#pullrequestreview-6580457512
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on the `mcp-nixos` change (`870e66ef`, dropping the `mcp_1` override) as `mcp-nixos` maintainer — thanks for keeping this moving! Once this merges, we'll bump `mcp-nixos` to `3.2.4` (which supports `fastmcp >= 4.0.0`, including `4.1.8`).

One quick note on the remaining `ha-mcp` failure from the latest `nixpkgs-review`: `pkgs/by-name/ha/ha-mcp/package.nix` still pins `mcp = final.mcp_1` (and `python3Packages.ha-mcp` notes `# requires mcp<2`), so pinning `fastmcp = final.fastmcp_3` / `fastmcp-slim = final.fastmcp-slim_3` like `pdf-mcp` (`60bdb1f9`) should clear both `ha-mcp` and `home-assistant-custom-components.ha_mcp_tools`.

Reviewed-by: jamesbrink <jamesbrink@users.noreply.github.com>
