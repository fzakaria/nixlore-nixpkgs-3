From: =?utf-8?q?Roman_Pla=CC=81s=CC=8Cil?= <me@rplasil.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix test running
Date: Thu, 11 Apr 2019 03:50:47 +0000
Message-ID: <59296.patch.96fec4214d83@nixpkgs.nixlore.dev>
In-Reply-To: <59296@nixpkgs.nixlore.dev>
References: <59296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59296/commits/96fec4214d83f2e5e0e6d0657b4704935b2a2cb2
X-GitHub-Login: Quiark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 321fd7390598..7d53dbb3f1f1 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -69,8 +69,9 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkPhase = ''
     export LC_ALL="en_US.UTF-8"
+	export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
+    make test ARGS+="-E testgui --output-on-failure"
   '';
-    # make test ARGS+="-E testgui --output-on-failure"
 
   nativeBuildInputs = [ cmake makeWrapper qttools ];
 
