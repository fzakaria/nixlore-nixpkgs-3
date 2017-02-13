From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: fix fetch-cargo-deps when no Cargo dependencies
Date: Mon, 13 Feb 2017 11:40:29 +0000
Message-ID: <22735.patch.5987482bc766@nixpkgs.nixlore.dev>
In-Reply-To: <22735@nixpkgs.nixlore.dev>
References: <22735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22735/commits/5987482bc7669e4ae7afcac8078d095d12e07aa2
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-deps | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
index 54593994990f..4039decf253f 100755
--- a/pkgs/build-support/rust/fetch-cargo-deps
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -97,6 +97,10 @@ EOF
                   "registry+file:///dev/null"
     mv Cargo.lock $out/
 
+    # If there are no Cargo dependencies create an empty dummy rust registry
+    if [[ -z "$(echo $out/registry/cache/*)" ]]; then
+      mkdir -p $out/registry/cache/DUMMY
+    fi
 
     # Let's replace $indexHash with something more deterministic
     mv $out/registry/cache/* $out/registry/cache/HASH
