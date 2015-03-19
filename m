From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] startkde: Fix `kdostartupconfig5` path
Date: Thu, 19 Mar 2015 09:13:14 +0000
Message-ID: <6891.patch.d8b4536a8aae@nixpkgs.nixlore.dev>
In-Reply-To: <6891@nixpkgs.nixlore.dev>
References: <6891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6891/commits/d8b4536a8aaee6d1ca8f1a417db6284dac6efdff
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/plasma-5.2/default.nix b/pkgs/desktops/plasma-5.2/default.nix
index 3b4aa6527355..dfaafa06a77a 100644
--- a/pkgs/desktops/plasma-5.2/default.nix
+++ b/pkgs/desktops/plasma-5.2/default.nix
@@ -132,6 +132,10 @@ let
       plasma-workspace = with pkgs; super.plasma-workspace // {
         buildInputs = with xlibs;
           super.plasma-workspace.buildInputs ++ [ libSM libXcursor pam ];
+        postPatch = ''
+          substituteInPlace startkde/kstartupconfig/kstartupconfig.cpp \
+            --replace kdostartupconfig5 $out/bin/kdostartupconfig5
+        '';
         postInstall = ''
           # We use a custom startkde script
           rm $out/bin/startkde
