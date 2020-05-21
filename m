From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 21 May 2020 07:19:33 +0000
Message-ID: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continued from https://github.com/NixOS/nixpkgs/pull/87853

cc @grahamc @Mic92 

Using `ofborg` is probably better but this might be useful for now?

This action will only start if something in `/doc` or `/nixos/doc` is modified so most contributors shouldn't see it.

Each job will skip the cachix action/building the manual unless its paths have changed. 

They could be split further into one action per path if we really wanted to save a couple of seconds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88488
base-commit: c25f55e38b2a989e1dd2a698210ea252290a1645
