From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvish: add shellPath passthru
Date: Thu, 15 Feb 2018 02:36:18 +0000
Message-ID: <34991.patch.9a685df4bc35@nixpkgs.nixlore.dev>
In-Reply-To: <34991@nixpkgs.nixlore.dev>
References: <34991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34991/commits/9a685df4bc350620b9173101cab6c65b57e528f0
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 5a00a1ee4195..086fca480bb3 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -20,4 +20,8 @@ buildGoPackage rec {
     maintainers = with maintainers; [ vrthra ];
     platforms = with platforms; linux ++ darwin;
   };
+
+  passthru = {
+    shellPath = "/bin/elvish";
+  };
 }
