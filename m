From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] google-cloud-cpp: enable strictDeps
Date: Thu, 31 Dec 2026 11:25:20 +0000
Message-ID: <609787.patch.d0fd4c37437b@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/d0fd4c37437b662ed8174ee00a4d23c73da54862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112520.XpRYJzPJBCXFfwwPrr_vzpQToKe0rwGFsDJTt2B0hFk@z>

---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index a2919dea36d1..534fcb4734a3 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ];
 
+  strictDeps = true;
+
   doInstallCheck = true;
 
   preInstallCheck =
