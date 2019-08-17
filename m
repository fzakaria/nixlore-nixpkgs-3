From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 20:45:37 +0000
Message-ID: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What?

At the moment running `anki` fails with

```
qt: Could not find the Qt platform plugin "xcb" in ""
qt: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

This PR fixes it, properly, by inheriting the hook from the `pyqtwebengine` so that QT versions match.

# Why?

The use of `wrapQtAppsHook` is now required for Qt apps. See #65399 for more info.

# `git log`

- pyqtwebengine: passthru wrapQtAppsHook

- anki: use wrapQtAppsHook from pyqtwebengine

- anki: add myself as a maintainer

  (Adding to the front of the list because it was I who added this expression to
  nixpkgs in e00c03101f8d052473fee17e5f7a6a975dc5edb4 7 years ago. :])

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (1):
    - anki
- On aarch64-linux: noop
- On x86_64-darwin:
  - Updated (1):
    - anki

/cc @Profpatsch @asymmetric @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66796
base-commit: 3ea29d51565c64ac5dbe68eee77098d902915abd
