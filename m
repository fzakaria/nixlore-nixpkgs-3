From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arrow-cpp: enable strictDeps
Date: Sun, 27 Dec 2026 11:56:34 +0000
Message-ID: <608021.patch.03a5f455615f@nixpkgs.nixlore.dev>
In-Reply-To: <608021@nixpkgs.nixlore.dev>
References: <608021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608021/commits/03a5f455615f96fb7e9ecb5f5f20dd5af7f2dd87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 076f34e74b76..c8307d497aaf 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -229,6 +229,8 @@ stdenv.mkDerivation (finalAttrs: {
     azure-sdk-for-cpp.storage-files-datalake
   ];
 
+  strictDeps = true;
+
   # fails tests on glibc with this enabled
   hardeningDisable = [ "glibcxxassertions" ];
 
