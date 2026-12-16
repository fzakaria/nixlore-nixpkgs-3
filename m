From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-analyzer: disable auto update on wrapped package
Date: Wed, 16 Dec 2026 14:49:22 +0000
Message-ID: <603226.patch.822caf4da173@nixpkgs.nixlore.dev>
In-Reply-To: <603226@nixpkgs.nixlore.dev>
References: <603226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603226/commits/822caf4da17319740c87a159f3f4e85a6c155d31
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-analyzer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rust-analyzer/package.nix b/pkgs/by-name/ru/rust-analyzer/package.nix
index cfd03a62a601..8077efd6c8b9 100644
--- a/pkgs/by-name/ru/rust-analyzer/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer/package.nix
@@ -11,6 +11,7 @@
 runCommand "${pname}-${version}"
   {
     inherit pname version;
+    # nixpkgs-update: no auto update
     inherit (rust-analyzer-unwrapped) src meta;
     nativeBuildInputs = [ makeWrapper ];
   }
