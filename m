From: "Pierre Radermecker" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.servant_0_9: fix compilation issue #19819
Date: Tue, 01 Nov 2016 23:30:35 +0000
Message-ID: <20068.patch.b77a057678e3@nixpkgs.nixlore.dev>
In-Reply-To: <20068@nixpkgs.nixlore.dev>
References: <20068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20068/commits/b77a057678e32ad7ec817381bc75bd616b2f8f1c
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 50bb3695a715..5147fe7b61cb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1041,4 +1041,15 @@ self: super: {
     http-conduit = self.http-conduit_2_2_3;
   });
 
+  # http-api-data_0.3.x requires QuickCheck > 2.9
+  http-api-data_0_3_2 = dontCheck super.http-api-data_0_3_2;
+  servant_0_9_1_1 = super.servant_0_9_1_1.overrideScope (self: super: {
+    http-api-data = self.http-api-data_0_3_2;
+  });
+  servant-client_0_9_1_1 = super.servant-client_0_9_1_1.overrideScope (self: super: {
+    http-api-data = self.http-api-data_0_3_2;
+    servant-server = self.servant-server_0_9_1_1;
+    servant = self.servant_0_9_1_1;
+  });
+
 }
