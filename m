From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] home-manager:init at 2017-10-11
Date: Wed, 11 Oct 2017 22:14:53 +0000
Message-ID: <30330.patch.66f9f050319a@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/66f9f050319a2c0e08eb62fdf1b1f25d7be57e10
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/home-manager/default.nix             | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/home-manager/default.nix

diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
new file mode 100644
index 000000000000..8a2599a51683
--- /dev/null
+++ b/pkgs/applications/misc/home-manager/default.nix
@@ -0,0 +1,48 @@
+#Taken directly from
+#https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
+
+{ pkgs
+
+  # Extra path to the Home Manager modules. If set then this path will
+  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
+  # `$HOME/.nixpkgs/home-manager/modules`.
+, modulesPath ? null
+}:
+
+let
+
+  modulesPathStr = if modulesPath == null then "" else modulesPath;
+
+in
+
+pkgs.stdenv.mkDerivation rec{
+  name = "home-manager-${version}";
+  version="2017-10-11";
+  src=pkgs.fetchFromGitHub{
+    owner="rycee";
+    repo="home-manager";
+    rev="7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
+    sha256="04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
+  };
+  phases = [ "installPhase" ];
+
+  installPhase = let
+    dot = "${src}/home-manager/home-manager" ;
+
+  in ''
+    install -v -D -m755 ${dot} $out/bin/home-manager
+
+    substituteInPlace $out/bin/home-manager \
+      --subst-var-by bash "${pkgs.bash}" \
+      --subst-var-by coreutils "${pkgs.coreutils}" \
+      --subst-var-by less "${pkgs.less}" \
+      --subst-var-by MODULES_PATH '${modulesPathStr}' \
+      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
+  '';
+
+  meta = with pkgs.stdenv.lib; {
+    description = "A user environment configurator";
+    maintainers = [ maintainers.rycee ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d87a483beef..083048d29137 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1115,6 +1115,8 @@ with pkgs;
 
   hid-listen = callPackage ../tools/misc/hid-listen { };
 
+  home-manager = callPackage ../applications/misc/home-manager {};
+
   hostsblock = callPackage ../tools/misc/hostsblock { };
 
   hr = callPackage ../applications/misc/hr { };
