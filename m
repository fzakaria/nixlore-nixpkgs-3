From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] traccar: use gradle_8
Date: Sun, 30 Aug 2026 20:45:25 +0000
Message-ID: <558158.patch.aed3badc2219@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/aed3badc22191fe64e1ed7e8b6ea91d200a9600a
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traccar/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
index 9f8e1212fcd1..3834914304b6 100644
--- a/pkgs/by-name/tr/traccar/package.nix
+++ b/pkgs/by-name/tr/traccar/package.nix
@@ -5,7 +5,7 @@
   fetchNpmDeps,
   makeWrapper,
   npmHooks,
-  gradle,
+  gradle_8,
   jdk_headless,
   jre_minimal,
   nodejs,
@@ -23,6 +23,7 @@ let
       "jdk.crypto.ec"
     ];
   };
+  gradle = gradle_8;
   protobuf = protobuf_35;
   protobufJavaVer = import ./protobuf-java-version.nix;
 in
