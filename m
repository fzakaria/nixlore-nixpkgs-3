From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandem: init at 1.5.0
Date: Sat, 28 Mar 2020 10:53:45 +0000
Message-ID: <83584.patch.3fcab166cde0@nixpkgs.nixlore.dev>
In-Reply-To: <83584@nixpkgs.nixlore.dev>
References: <83584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83584/commits/3fcab166cde062133f57e2793e817acdfeef4cb3
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/tandem/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/tandem/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/tandem/default.nix b/pkgs/applications/networking/instant-messengers/tandem/default.nix
new file mode 100644
index 000000000000..855a8b5841ec
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/tandem/default.nix
@@ -0,0 +1,30 @@
+{ appimageTools, fetchurl, writeTextFile, lib }:
+let
+  version = "1.5.0";
+  tandemApp = appimageTools.wrapType2 {
+    name = "tandem";
+    src = fetchurl {
+      url = "https://tandem-app.sfo2.cdn.digitaloceanspaces.com/Tandemx86_64${version}.AppImage";
+      sha256 = "0xg0vzznqvq38zwdq32d9ryliwfpss1qigprx7jd9kpswknx90w8";
+    };
+    extraPkgs = pkgs: [ pkgs.at-spi2-core ];
+  };
+in with lib; addMetaAttrs {
+    description = "A virtual office for remote teams";
+    homepage = https://tandem.chat;
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.chpatrick ];
+  }
+  (writeTextFile {
+    name = "tandem-${version}";
+    executable = true;
+    destination = "/bin/tandem";
+    # TODO: Without this, tandem fails with:
+    # The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that .../tandem-extracted/chrome-sandbox is owned by root and has mode 4755.
+    # Ideally this would use the Chromium sandbox somehow.
+    text = ''
+      #!/usr/bin/env bash
+      ${tandemApp}/bin/tandem --no-sandbox "$@"
+    '';
+  })
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28665941d61a..be84d20ed266 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17796,6 +17796,8 @@ in
 
   slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
 
+  tandem = callPackage ../applications/networking/instant-messengers/tandem { };
+
   singularity = callPackage ../applications/virtualization/singularity {
     # XXX: the build is finding references to Go when compiled with go v1.12
     go = go_1_11;
