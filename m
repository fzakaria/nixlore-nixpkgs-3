From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/48] rust-analyzer: disable auto update on wrapped package
Date: Mon, 07 Dec 2026 12:51:22 +0000
Message-ID: <598753.patch.9770d44828b7@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/9770d44828b7b3a394a8651f49b49db715ca1cb5
X-GitHub-Login: Guelakais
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
