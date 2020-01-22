From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Downgrade wine-mono
Date: Wed, 22 Jan 2020 17:56:04 +0000
Message-ID: <78309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78309
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When installing a new prefix, wine takes the wine-mono installer from share/wine/mono and installs it.
However, the needed version is hardcoded:
```
[pid 12196] openat(AT_FDCWD, "/nix/store/f5n2fkylvyyvd6faj11h3x7agbdv3c33-wine-4.0.2/share/wine/mono/wine-mono-4.7.5.msi", O_RDONLY|O_LARGEFILE) = -1 ENOENT (No such file or directory)
```

nixpkgs bundles the wrong version, which is currently 4.9.2.
So we either patch the source code so it looks for the current version, or we downgrade wine-mono.

**To Reproduce**
Steps to reproduce the behavior:
1. Drop ~/.cache/wine
2. Create a new wine prefix

**Expected behavior**
wine-mono should automatically be installed without any further questions.

cc @avnik @7c6f434c @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78309
