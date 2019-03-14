From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages: 4.14 -> 4.19
Date: Thu, 14 Mar 2019 14:12:25 +0000
Message-ID: <57641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57641
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should bring back kernel 4.19 as our default kernel by applying a patch that fixes our overlayfs regression (#54509).

I'm basing this against `master` first and we can backport it to stable later once we got it tested well enough™.

Tested this only against the `kernel-latest` NixOS test so far ~~, so we should probably add a Hydra job to make sure this doesn't introduce additional breakages~~.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57641
base-commit: 107d9bcfcfdb49d582866f4bbcea19652a2caf30
