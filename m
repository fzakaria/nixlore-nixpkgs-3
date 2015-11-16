From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell "pkg.env" attributes don't contain propagated build inputs
Date: Mon, 16 Nov 2015 12:20:42 +0000
Message-ID: <11049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11049
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic builder constructs a `nix-shell` environment that contains the build inputs specified directly for `pkg`, but it does not include those dependencies that are propagated by the dependencies of `pkg`. This causes inconsistent behavior i.e. when building `taffybar`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11049
