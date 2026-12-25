From: "Mohammad Ali Talebi" <31937560+mhmdalitalebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: fix auto update by using cargoLock
Date: Fri, 25 Dec 2026 14:55:51 +0000
Message-ID: <607247.patch.d8970224470e@nixpkgs.nixlore.dev>
In-Reply-To: <607247@nixpkgs.nixlore.dev>
References: <607247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607247/commits/d8970224470e8499b10486ca64d82450153e0277
X-GitHub-Login: mhmdalitalebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update-script doesn't work when there are
multiple hashes. by using cargoLock instead of cargoHash
this is no longer an issue.
---
 pkgs/by-name/gr/gram/Cargo.lock  | 13195 +++++++++++++++++++++++++++++
 pkgs/by-name/gr/gram/package.nix |    37 +-
 2 files changed, 13229 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/gr/gram/Cargo.lock

[nixlore: this patch is 305786 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gr/gram/Cargo.lock b/pkgs/by-name/gr/gram/Cargo.lock
diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d8970224470e8499b10486ca64d82450153e0277.patch
