From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use absolute path to load libxcb.so
Date: Tue, 01 Dec 2015 12:12:09 +0000
Message-ID: <11386.patch.9b166f0db22a@nixpkgs.nixlore.dev>
In-Reply-To: <11386@nixpkgs.nixlore.dev>
References: <11386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11386/commits/9b166f0db22a1cecabc88013c66dd6e0691e9a06
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 537decb24ca0..5505ab0b1cb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21967,6 +21967,11 @@ in modules // {
       md5 = "fa13f3fee67c83016a1242982a7c8bda";
     };
 
+    patchPhase = ''
+      # Hardcode cairo library path
+      sed -e 's,ffi\.dlopen(,&"${pkgs.xorg.libxcb}/lib/" + ,' -i xcffib/__init__.py
+    '';
+
     propagatedBuildInputs = [ self.cffi self.six ];
 
     meta = {
