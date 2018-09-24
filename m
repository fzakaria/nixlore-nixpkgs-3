From: "Herman Fries" <h.fries@nyris.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet-sdk: Unpack to a subdirectory to prevent copying build files
Date: Mon, 24 Sep 2018 13:56:23 +0000
Message-ID: <47269.patch.4ad4dabad032@nixpkgs.nixlore.dev>
In-Reply-To: <47269@nixpkgs.nixlore.dev>
References: <47269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47269/commits/4ad4dabad03213469bcda3159d26b038e6992fd7
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sdk/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
index 0e28e041cc5d..8a79b36d526f 100644
--- a/pkgs/development/compilers/dotnet/sdk/default.nix
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -21,7 +21,11 @@ in
       sha512 = "639f9f68f225246d9cce798d72d011f65c7eda0d775914d1394df050bddf93e2886555f5eed85a75d6c72e9063a54d8aa053c64c326c683b94e9e0a0570e5654";
     };
 
-    unpackPhase = "tar xvzf $src";
+    unpackPhase = ''
+    mkdir src
+    cd src
+    tar xvzf $src
+    '';
 
     buildPhase = ''
       runHook preBuild
