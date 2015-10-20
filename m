From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ansible: fix constants.py patching, do not propagate pythonpaths
Date: Tue, 20 Oct 2015 18:24:07 +0000
Message-ID: <10501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10501
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't a need to propagate pythonpaths from ansible, since the executables are already wrapped with it and they pollute the environment of packages that depend on them. In addition the `sed` expression to patch `constants.py` was incorrect and not patching anything.

I'm not sure who I should tag on this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10501
base-commit: c0a963e3cc6bd9c049f6db198a6acf92ee795e4e
