From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnutls-kdh: fix build and use nettle_3_4
Date: Mon, 28 Oct 2019 04:32:24 +0000
Message-ID: <72138.patch.943195f1553f@nixpkgs.nixlore.dev>
In-Reply-To: <72138@nixpkgs.nixlore.dev>
References: <72138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72138/commits/943195f1553fd68309cf4e571ac36a060155b674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9570b0a60f38..fc80b84d69fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11267,6 +11267,7 @@ in
 
   gnutls-kdh = callPackage ../development/libraries/gnutls-kdh/3.5.nix {
     gperf = gperf_3_0;
+    nettle = nettle_3_4; # https://github.com/arpa2/gnutls-kdh/issues/2
   };
 
   gpac = callPackage ../applications/video/gpac { };
