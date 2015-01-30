From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: Disable copying libgcc when cross compiling.
Date: Fri, 30 Jan 2015 20:36:35 +0000
Message-ID: <6070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6070
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is only needed for native bootstrapping.
Without this fix we would end up with the _native_ libgcc in there while cross-compiling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6070
base-commit: 2d19af84de6eb711bb421ac9224b0aa737a45ef0
