From: "Ken Micklas" <kmicklas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoom-us: fix preInstall
Date: Fri, 16 Mar 2018 19:07:54 +0000
Message-ID: <37190.patch.0e9d1fad4d42@nixpkgs.nixlore.dev>
In-Reply-To: <37190@nixpkgs.nixlore.dev>
References: <37190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37190/commits/0e9d1fad4d42ef72f34140641804f16f6db8c198
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 49311bc59303..03b4b980929c 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -59,7 +59,7 @@ in stdenv.mkDerivation {
   ];
 
   installPhase = ''
-    $preInstallHooks
+    runHook preInstall
 
     packagePath=$out/share/zoom-us
     mkdir -p $packagePath
