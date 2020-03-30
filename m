From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] pythonPackages.scikit-build: fix python3.8 bug
Date: Mon, 30 Mar 2020 13:01:02 +0000
Message-ID: <83774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83774
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Backports #83509

ZHF: #80379

Python3.8 removes ``platform.linux_distribution()`` call,
must use ``pythonPackages.distro`` to get same information.
Closes #83305
Upstream PR: https://www.github.com/scikit-build/scikit-build/pull/458
Also formatting.

(cherry picked from commit c8dd834189492ea1a0b24695f71e3c6e0da31b94)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83774
base-commit: 8137763956a18a0fdd94bfed58251c06b9e6cee0
