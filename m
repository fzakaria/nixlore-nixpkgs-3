From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openafs-client: 1.6.9 -> 1.6.14, fix build
Date: Sun, 30 Aug 2015 03:37:09 +0000
Message-ID: <9546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9546
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upgrade 1.6.9 -> 1.6.14
- Support all kernels
- Clean up nested smart-quotes that seemed to be causing a build failure
- Remove redundant `assert isLinux`: already checked by `meta.platforms`

I've confirmed that this builds with kernel 3.18 and 4.1 on `x86_64-linux`. Let's get it into Hydra and see if it breaks anywhere else. I haven't tested functionality and don't have an AFS cluster on which to do so.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9546
base-commit: 1d7843784880c3d75b9d858528282b450dbd2184
