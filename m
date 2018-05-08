From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Tue, 08 May 2018 22:39:19 +0000
Message-ID: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request doesn't yet build. I have a separate pull request
for the first two packages in this series, since they build fine.

The problem starts at the "outcome" package. It fails with:

    installing
    /build/outcome-0.1.0a0/dist /build/outcome-0.1.0a0
    Processing ./outcome-0.1.0a0-py2.py3-none-any.whl
    Collecting attrs (from outcome==0.1.0a0)
      Could not find a version that satisfies the requirement attrs (from outcome==0.1.0a0) (from versions: )
    No matching distribution found for attrs (from outcome==0.1.0a0)
    builder for '/nix/store/2k15pq05a7iv97fy6p2yxzqd5hzlk5h8-python3.6-outcome-0.1.0a0.drv' failed with exit code 1

Even though attrs is in its propagatedBuildInputs... any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40191
base-commit: 2d4e30ccb028e2d0369460e2b9b3462a89bf954e
