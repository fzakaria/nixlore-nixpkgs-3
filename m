From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qscintilla and dependencies are marked broken on stable
Date: Sun, 10 Nov 2019 00:53:35 +0000
Message-ID: <73148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73148
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
* As of commit 653c9e2c "qscintilla: 2.9.4 -> 2.11.2" pkgs.qscintilla is marked as broken on stable.
* This commit got apparently merged into nixos-19.09 via #72249.
* This breaks all dependencies like the fairly widely used octave.

**To Reproduce**
1. checkout nixos-19.09
2. `nix build -f . qscintilla`
3. `error: Package ‘qscintilla-qt4-2.11.2’ in <..>/pkgs/development/libraries/qscintilla/default.nix:56 is marked as broken, refusing to evaluate.`

**Additional context**
See here, that hydra stopped building 'qscintilla' when the PR got merged: https://hydra.nixos.org/job/nixos/release-19.09/nixpkgs.qscintilla.x86_64-linux

It seems like other packages appeared at the same time. Maybe octave can be fixed by choosing a different dependency?

Ironically the pr specifically talks about the dangers of backporting …

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: qscintilla, octave
```
/cc @peterhoeg, @lsix, @jonringer, @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73148
