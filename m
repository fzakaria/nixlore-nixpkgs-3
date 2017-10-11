From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Integrate rycee's suggestions
Date: Wed, 11 Oct 2017 22:14:55 +0000
Message-ID: <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/74a2c4a141ec95b7477948b8fd630dd00502423c
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/home-manager/default.nix             | 51 -------------------
 .../home-manager/default.nix                  | 45 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 46 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/misc/home-manager/default.nix
 create mode 100644 pkgs/tools/package-management/home-manager/default.nix

diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
deleted file mode 100644
index eda03762ac56..000000000000
--- a/pkgs/applications/misc/home-manager/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-#Taken directly from
-#https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
-
-{ pkgs
-
-  # Extra path to the Home Manager modules. If set then this path will
-  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
-  # `$HOME/.nixpkgs/home-manager/modules`.
-, modulesPath ? null
-}:
-
-let
-
-  modulesPathStr = if modulesPath == null then "" else modulesPath;
-
-in
-
-pkgs.stdenv.mkDerivation rec{
-  name = "home-manager-${version}";
-  version="2017-10-11";
-  src=pkgs.fetchFromGitHub{
-    owner="rycee";
-    repo="home-manager";
-    rev="7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
-    sha256="04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
-  };
-  buildInputs=[pkgs.makeWrapper];
-  phases = [ "installPhase" ];
-
-  installPhase = let
-    dot = "${src}/home-manager/home-manager" ;
-
-  in ''
-    install -v -D -m755 ${dot} $out/bin/home-manager
-
-    substituteInPlace $out/bin/home-manager \
-      --subst-var-by bash "${pkgs.bash}" \
-      --subst-var-by coreutils "${pkgs.coreutils}" \
-      --subst-var-by less "${pkgs.less}" \
-      --subst-var-by MODULES_PATH '${modulesPathStr}' \
-      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
-
-    wrapProgram $out/bin/home-manager --prefix NIX_PATH : home-manager=${src}/modules
-  '';
-
-  meta = with pkgs.stdenv.lib; {
-    description = "A user environment configurator";
-    maintainers = [ maintainers.rycee ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
new file mode 100644
index 000000000000..f3cda2bee35e
--- /dev/null
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -0,0 +1,45 @@
+#Taken directly from
+#https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
+
+{ pkgs,bash,coreutils,less,stdenv,makeWrapper,fetchFromGitHub
+
+  # Extra path to the Home Manager modules. If set then this path will
+  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
+  # `$HOME/.nixpkgs/home-manager/modules`.
+, modulesPath ? null
+}:
+
+stdenv.mkDerivation rec{
+  name = "home-manager-${version}";
+  version = "2017-10-11";
+  src=fetchFromGitHub{
+    owner = "rycee";
+    repo = "home-manager";
+    rev = "7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
+    sha256 = "04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
+  };
+  buildInputs=[makeWrapper];
+  phases = [ "installPhase" ];
+
+  installPhase = let
+    dot = "${src}/home-manager/home-manager" ;
+    mod = if modulesPath == null then "${src}/modules" else modulesPath;
+
+  in ''
+    install -v -D -m755 ${dot} $out/bin/home-manager
+
+    substituteInPlace $out/bin/home-manager \
+      --subst-var-by bash "${bash}" \
+      --subst-var-by coreutils "${coreutils}" \
+      --subst-var-by less "${less}" \
+      --subst-var-by MODULES_PATH '${mod}' \
+      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
+
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A user environment configurator";
+    maintainers = [ maintainers.rycee ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 083048d29137..10efe2b4b199 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1115,7 +1115,7 @@ with pkgs;
 
   hid-listen = callPackage ../tools/misc/hid-listen { };
 
-  home-manager = callPackage ../applications/misc/home-manager {};
+  home-manager = callPackage ../tools/package-management/home-manager {};
 
   hostsblock = callPackage ../tools/misc/hostsblock { };
 
