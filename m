From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] moletun: init at 2.3.1
Date: Wed, 16 Dec 2026 12:24:34 +0000
Message-ID: <603180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603180
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216122434.yET1zR5U4gmqV_wnuW8GgrrSp1jtSWCcNxdDf6BYnTM@z>

Adds MoleTun, a desktop client for playing LAN games with friends over the internet.

- Package: `moletun`
- Version: 2.3.1
- License: unfree (binary redistribution)
- Uses the official `.deb`, `autoPatchelfHook` and `wrapGAppsHook3`.
- The client needs `CAP_NET_ADMIN` and `CAP_NET_RAW` to create virtual LAN tunnels. The `moletun` wrapper checks for `/run/wrappers/bin/moletun-core` and uses it when present; on NixOS users can set it up with:

```nix
security.wrappers.moletun-core = {
  source = "${pkgs.moletun}/libexec/mole";
  capabilities = "cap_net_admin,cap_net_raw+ep";
  owner = "root";
  group = "root";
};
```

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A moletun --impure` succeeds on `x86_64-linux`.
- Without the capability wrapper, `moletun` exits with the upstream `CAP_NET_ADMIN` message (expected).

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603180
base-commit: 45c97cdcb83ced56955de9e47be3aa005dddef32
