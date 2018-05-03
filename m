From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] darwin.libSystem: multiple outputs
Date: Thu, 03 May 2018 18:43:42 +0000
Message-ID: <39940.patch.69d1b7ab79cc@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940/commits/69d1b7ab79cc5e46d4b419cfe95c30e58f801a85
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds 2 outputs for libSystem:

- out
- dev

should shrink closure sizes
---
 .../darwin/apple-source-releases/Libsystem/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index 28406c9751dc..89dc6eb74de9 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -7,6 +7,8 @@ appleDerivation rec {
 
   nativeBuildInputs = [ cpio ];
 
+  outputs = [ "out" "dev" ];
+
   installPhase = ''
     export NIX_ENFORCE_PURITY=
 
