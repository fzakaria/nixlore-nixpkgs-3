From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add meta
Date: Thu, 22 Sep 2016 19:17:01 +0000
Message-ID: <18845.patch.4fb5a71672d5@nixpkgs.nixlore.dev>
In-Reply-To: <18845@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845/commits/4fb5a71672d5e4342ac21c3d2e0194d4ea7e4446
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index 6964a93d4b32..8b18091009fd 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -15,4 +15,11 @@ buildGoPackage rec {
   };
 
   goDeps = ./deps.nix;
+
+  meta = with stdenv.lib; {
+    description = "C14 is designed for data archiving & long-term backups.";
+    homepage = "https://www.online.net/en/c14";
+    license = licenses.mit;
+    maintainers = with maintainers; [ 41px ];
+  };
 }
