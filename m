From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] qt6.qtgrpc: add protobuf to nativeBuildInputs
Date: Sun, 09 Aug 2026 12:12:23 +0000
Message-ID: <550761.patch.f4290ea8cea6@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/f4290ea8cea643da1ffa4d6c759143c75e21967d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121223.sy0BQIZOBh2azqGcyZuQy9iDcbxC1V4UkVyI5QPBFec@z>

cmake/FindWrapProtoc.cmake suppresses the CMAKE_PREFIX_PATH lookup when
CMAKE_CROSSCOMPILING is set, so plain $PATH is the only way left to find
a runnable protoc, and with strictDeps $PATH is nativeBuildInputs.  The
buildInputs entry stays: that one provides the C++ library.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/development/libraries/qt-6/modules/qtgrpc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
index 28092b27e13e..15ca4905c05b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
@@ -17,4 +17,8 @@ qtModule {
     protobuf
     grpc
   ];
+
+  nativeBuildInputs = [
+    protobuf # for protoc executable
+  ];
 }
