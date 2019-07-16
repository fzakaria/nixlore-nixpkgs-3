From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pius: perl should be a runtime dependency, not a build-time one
Date: Tue, 16 Jul 2019 06:48:10 +0000
Message-ID: <64870.patch.5e54487080f8@nixpkgs.nixlore.dev>
In-Reply-To: <64870@nixpkgs.nixlore.dev>
References: <64870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64870/commits/5e54487080f82505fbd96b0c9a1bf5f0a1f7d0a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 61bc03c017f18e2fe54d209ae8ba8a42033b9564, patch-shebangs
now distinguishes between build-time and runtime dependencies.

Prior to this commit, perl was not being placed in patch-shebangs'
search path when it is run during the fixup phase.
---
 pkgs/tools/security/pius/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index 6ae69505f066..5aa4ad47d42b 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication {
     done
   '';
 
-  nativeBuildInputs = [ perl ];
+  buildInputs = [ perl ];
 
   meta = {
     homepage = https://www.phildev.net/pius/;
