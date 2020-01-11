From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 10:43:13 +0000
Message-ID: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds. It works. Should be ready to merge.

# `git log`

- Revert "firefoxPackages.tor-browser*, tor-browser-bundle: remove"

  This reverts commit 1efaa03d95ec5c8080c0e5bff91c41e4b3acf0a0.

  Reverts #77452. /cc @flokli @alyssais

- firefoxPackages.tor-browser: unpack sources much more efficiently

  We don't need to spend time tracking hardlinks in `cp`,
  `find ... -exec ...` is also very very very very sloooooooooooooooooooooooooooooow,
  `find` followed by `xargs` with batching is equivalent, but much faster.

- firefoxPackages.tor-browser: mark older versions as insecure

- firefoxPackages.tor-browser: 8.5.6 -> 9.0.4

- firefoxPackages.tor-browser: fix build ("only" warnings)

- firefoxPackages.tor-browser: add a reference to the upstream ticket

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - New (2):
    - firefoxPackages.tor-browser
    - tor-browser-bundle
- On aarch64-linux: ditto
- On x86_64-darwin:
  - New (1):
    - firefoxPackages.tor-browser

`tor-browser-bundle` now needs to be reworked for tor-browser with internalized tor-launcher. /cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77507
base-commit: 8663b7b3b519da326f5397f0a889e4f032a5587d
