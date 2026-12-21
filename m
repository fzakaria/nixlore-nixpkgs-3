From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fastcrw: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:14 +0000
Message-ID: <605519.patch.08d1c519b49a@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/08d1c519b49ac82f0d9cd1b04f2d41e9a739bdd1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fa/fastcrw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index 5da103a46dc3..11463b7052d3 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -30,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ aws-lc ];
 
+  __darwinAllowLocalNetworking = true;
+
   # The crw-cli journeys drive the built binary against local mock servers, but
   # rustls still refuses to construct a client without a system trust store.
   nativeCheckInputs = [ cacert ];
