From: "Ashley Nelson" <amn@fantashley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] or-tools: build pybind11-protobuf against the pinned protobuf
Date: Tue, 29 Dec 2026 20:23:53 +0000
Message-ID: <609091.patch.60ffc7de36f0@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/60ffc7de36f026211e473cf461f7167a491e8413
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/or/or-tools/package.nix           | 1 +
 pkgs/by-name/or/or-tools/pybind11-protobuf.nix | 6 ------
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index c47f546c55eb..54cf6ba7b8aa 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -59,6 +59,7 @@ let
   };
   pybind11-protobuf' = callPackage ./pybind11-protobuf.nix {
     inherit (python3.pkgs) buildPythonPackage;
+    protobuf = protobuf';
     pybind11 = pybind11';
   };
   # re2 must also use the same abseil version, else these two versions will conflict during linking
diff --git a/pkgs/by-name/or/or-tools/pybind11-protobuf.nix b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
index 6e4df8b78a37..f64ec31632b7 100644
--- a/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
@@ -32,12 +32,6 @@ buildPythonPackage {
     # Original fix for version pinning
     substituteInPlace cmake/dependencies/CMakeLists.txt \
       --replace-fail 'find_package(protobuf 5.29.2 REQUIRED)' 'find_package(protobuf REQUIRED)'
-
-    # Fix for Protobuf 34.0 (absl::string_view migration)
-    substituteInPlace pybind11_protobuf/proto_cast_util.cc \
-      --replace-fail "const std::string& filename" "absl::string_view filename" \
-      --replace-fail "const std::string& symbol_name" "absl::string_view symbol_name" \
-      --replace-fail "const std::string& containing_type" "absl::string_view containing_type"
   '';
 
   nativeBuildInputs = [ cmake ];
