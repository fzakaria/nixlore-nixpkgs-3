From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager_l2tp: fixup
Date: Wed, 03 Aug 2016 20:38:47 +0000
Message-ID: <17490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17490
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`network-manager-applet` (and it's GNOME-dependencies) will be installed
disregarding `withGnome` option when `networking.networkmanager.enabled = true`.
This patch fixes it.

To check the things, a minimal config example is [here](https://gist.github.com/zohl/6b8f8f2af727f13327d3799e75706f2a).

```
NIXOS_CONFIG=$(pwd)/configuration.nix nixos-rebuild dry-build 2>&1 | grep -i gnome

# before:
  /nix/store/j7nl7ilzfhywcpv617nsjrqgk2a38402-gnome-keyring-3.20.0
  /nix/store/w9zm0m0wbwip5znjz81wa41snajmip3m-gnome-backgrounds-3.20

# after:
  (Nothing)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17490
base-commit: 8a0834c33519139542d7b08be26c3b74ff6fa744
