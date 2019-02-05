From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_PATH is polluted when setting nix.nixPath
Date: Tue, 05 Feb 2019 15:38:07 +0000
Message-ID: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/f3a114e088658786cfd5de5b2aa3e7cba9e96c64

This recent commit means that setting `nix.nixPath` does not fix the value of `NIX_PATH`. Now it is also
polluted with this reference to `~/.nix-defexpr/channels` which has now caused breakage for me on two different machines. 

The original commit didn't have this intent I believe as it was only intended to modify `NIX_PATH` if `nix.nixPath` wasn't set.

@dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55273
