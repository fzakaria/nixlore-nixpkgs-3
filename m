From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Tue, 15 Dec 2026 09:28:31 +0000
Message-ID: <602705.patch.82f72be23385@nixpkgs.nixlore.dev>
In-Reply-To: <602705@nixpkgs.nixlore.dev>
References: <602705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602705/commits/82f72be23385401cd642d93b072735de8644ae41
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 05d9b747981b..850e2587c026 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -8,8 +8,18 @@
   networkmanager,
   iptables,
   procps,
+  nix-update-script,
 }:
 
+let
+  runtimePath = lib.makeBinPath [
+    iw
+    iproute2
+    networkmanager
+    iptables
+    procps
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmcli-hotspot";
   version = "0.1.0";
@@ -17,37 +27,27 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "varchargvg";
     repo = "nmcli-hotspot";
-    tag = finalAttrs.version;
-    hash = "sha256-YIjHf0yMZZBmsCtNXIim9kZrQI/TZ/xHZcyXAEzo/j8=";
+    tag = "v${finalAttrs.version}";
+    hash = "";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  makeFlags = [
-    "-f"
-    "MakeFile"
-    "PREFIX=${placeholder "out"}"
-  ];
+  installFlags = [ "PREFIX=$(out)" ];
 
   postInstall = ''
     wrapProgram $out/bin/nmcli-hotspot \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          iw
-          iproute2
-          networkmanager
-          iptables
-          procps
-        ]
-      }
+      --prefix PATH : ${runtimePath}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "NetworkManager-native virtual Wi-Fi AP manager for single-card hotspot sharing";
     homepage = "https://github.com/varchargvg/nmcli-hotspot";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ varchargvg ];
     platforms = lib.platforms.linux;
     mainProgram = "nmcli-hotspot";
-    maintainers = with lib.maintainers; [ varchargvg ];
   };
 })
