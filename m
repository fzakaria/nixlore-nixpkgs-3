From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencv: enable strictDeps
Date: Wed, 30 Dec 2026 11:44:30 +0000
Message-ID: <609401.patch.301c0b3b6109@nixpkgs.nixlore.dev>
In-Reply-To: <609401@nixpkgs.nixlore.dev>
References: <609401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609401/commits/301c0b3b6109a61f151466d5cf628470f87f0ee7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 7c3ad280f9a3..54b2e6e1b717 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -470,6 +470,8 @@ effectiveStdenv.mkDerivation {
     cudaPackages.cuda_nvcc
   ];
 
+  strictDeps = true;
+
   env = {
     # Configure can't find the library without this.
     OpenBLAS_HOME = optionalString withOpenblas openblas_.dev;
