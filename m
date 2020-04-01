From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium: Desktop-file validation fails
Date: Wed, 01 Apr 2020 10:04:36 +0000
Message-ID: <83951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83951
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When bulding `vscodium`, desktop-file validation fails with:
```
Running desktop-file validation
/nix/store/qzmdq9i9mb1rcp5bfaf0myd6k3acqnnr-codium.desktop/share/applications/codium.desktop: error: value "@out@/share/pixmaps/code.png" for key "Icon" in group "Desktop Entry" looks like a relative path, instead of being an absolute path to an icon or an icon name
/nix/store/qzmdq9i9mb1rcp5bfaf0myd6k3acqnnr-codium.desktop/share/applications/codium.desktop: hint: value "Utility;TextEditor;Development;IDE;" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/qzmdq9i9mb1rcp5bfaf0myd6k3acqnnr-codium.desktop/share/applications/codium.desktop: error: value "@out@/share/pixmaps/code.png" for key "Icon" in group "Desktop Action new-empty-window" looks like a relative path, instead of being an absolute path to an icon or an icon name
builder for '/nix/store/4cjyrhh7dgnm3bddp29zwa4ly76jkzmg-codium.desktop.drv' failed with exit code 1
```
It might be related to this recent commit: 7df81361e48167ed5e8de12dac5969ae4670732d
Unfortunately I have no time right now to look into this myself.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A vscodium

**Expected behavior**
Build is successful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83951
