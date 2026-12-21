From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] josh: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:15 +0000
Message-ID: <605519.patch.c7c864cc01ce@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/c7c864cc01ce3ed2efd9dd6acce9a663c4a83e4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/jo/josh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
index 26d14edc877a..ddc0003436e7 100644
--- a/pkgs/by-name/jo/josh/package.nix
+++ b/pkgs/by-name/jo/josh/package.nix
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage {
     aws-lc
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     cacert
     git
