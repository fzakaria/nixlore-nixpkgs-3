From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] root: add setup-hook
Date: Sun, 04 Sep 2016 02:02:49 +0000
Message-ID: <18276.patch.7b9deaba8161@nixpkgs.nixlore.dev>
In-Reply-To: <18276@nixpkgs.nixlore.dev>
References: <18276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18276/commits/7b9deaba8161703ddf960f6ea80f140a5f24a289
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix   | 2 ++
 pkgs/applications/science/misc/root/setup-hook.sh | 9 +++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/applications/science/misc/root/setup-hook.sh

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index a736bdad2ea1..808af776e28b 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     homepage = "https://root.cern.ch/";
     description = "A data analysis framework";
diff --git a/pkgs/applications/science/misc/root/setup-hook.sh b/pkgs/applications/science/misc/root/setup-hook.sh
new file mode 100644
index 000000000000..197dc78c3c2c
--- /dev/null
+++ b/pkgs/applications/science/misc/root/setup-hook.sh
@@ -0,0 +1,9 @@
+thisroot () {
+    # Workaround thisroot.sh dependency on man
+    if [ -z "${MANPATH}" ]; then
+        MANPATH=:
+    fi
+    source @out@/bin/thisroot.sh
+}
+
+envHooks+=(thisroot)
