From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki no longer starts
Date: Mon, 23 Dec 2019 12:06:33 +0000
Message-ID: <76252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76252
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
anki-2.15 fails with:

qt: Could not find the Qt platform plugin "xcb" in ""
qt: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)

**To Reproduce**
Run anki

**Additional context**
I was able to fix this by reverting the change to ./pkgs/games/anki/default.nix made in the following commit:

commit abe3475df8fd133045cd01fb14e0d7013cecf66e
Author: worldofpeace <worldofpeace@protonmail.ch>
Date:   Tue Dec 10 18:23:57 2019 -0500

    treewide: remove bash snippets in flags

    Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76252
