From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build more slow python packages in Hydra
Date: Tue, 09 May 2017 02:11:01 +0000
Message-ID: <25630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25630
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point we stopped building them because most of them are a waste of space and take no time at all on user machines. We currently intentionally tell Hydra to build a couple of those packages because they're slow to build, but not many people know about that mechanism. Currently  I'm building shiboken which is taking a while and it would be nice to have a mechanism integrated in the package set to indicate that we want Hydra to build it. Does `hydraPlatforms` work on Python packages? It might be cool for us to use that a bit more in `pythonPackages` instead of having manual exclusions in `release.nix`.

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25630
