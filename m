From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackerel-agent: 0.87.3 -> 0.88.0
Date: Mon, 14 Dec 2026 13:58:33 +0000
Message-ID: <602333.patch.175fedaf8c81@nixpkgs.nixlore.dev>
In-Reply-To: <602333@nixpkgs.nixlore.dev>
References: <602333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602333/commits/175fedaf8c81789b707eda26edd64358738c9f5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackerel-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mackerel-agent/package.nix b/pkgs/by-name/ma/mackerel-agent/package.nix
index 284e09f0c4a4..e59dc57c451c 100644
--- a/pkgs/by-name/ma/mackerel-agent/package.nix
+++ b/pkgs/by-name/ma/mackerel-agent/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "mackerel-agent";
-  version = "0.87.3";
+  version = "0.88.0";
 
   src = fetchFromGitHub {
     owner = "mackerelio";
     repo = "mackerel-agent";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-oNGo59TnLsjgrmXkLCmwv6zrNCKAM/ckZk+J55LNvn8=";
+    sha256 = "sha256-Jj27H9xrC05037pK2RdBQftJLG92Y+r+v+9fDzl9kR0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
   nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ net-tools ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ iproute2 ];
 
-  vendorHash = "sha256-qKOHO8f5+AdoKUiFKjbAkfTy+YCg1q6vdfl4Yz9LPzc=";
+  vendorHash = "sha256-uCmKsUGZsmyWM4qjnc7ksCHQQOFLkKj3b40te+CkpCE=";
 
   subPackages = [ "." ];
 
