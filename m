From: "brendanlong" <brendanlong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: Update to 0.10.17
Date: Tue, 06 Jan 2015 08:28:55 +0000
Message-ID: <5599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5599
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Syncthing's repo moved
- One of the tests won't build on Go 1.3. I submitted [a pull request to fix that](https://github.com/syncthing/syncthing/pull/1183), and also just included the patch so we don't have to wait for the next release.
- Dependencies are easier to deal with now, since there's only one "internal" folder.
- The TestPredictableRandom test relies on global state, so we can't run it with -cpu.
- stcli doesn't exist anymore. I have no idea what this is so maybe someone else should sanity check this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5599
base-commit: e9d868de631597a82b28927fb89ba7c2dfa52def
