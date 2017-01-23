From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: add asOf helper
Date: Mon, 23 Jan 2017 14:29:09 +0000
Message-ID: <22058.patch.cc3b6d9f9a66@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058/commits/cc3b6d9f9a669878f24b1049417341c15a744586
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f90c451e6a7a..fdb8709bdfc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -75,6 +75,14 @@ in
   inherit (lib) lowPrio hiPrio appendToName makeOverridable;
   inherit (misc) versionedDerivation;
 
+  # Conveniently hop to a specific version of nixpkgs. We might want to use fetchTarball once
+  # theres's a public released version that supports locking down the sha256.
+  asOf = { rev, sha256 }: import (fetchFromGitHub {
+    owner = "NixOS";
+    repo  = "nixpkgs";
+    inherit rev sha256;
+  }) { inherit system config platform; };
+
   # Applying this to an attribute set will cause nix-env to look
   # inside the set for derivations.
   recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
