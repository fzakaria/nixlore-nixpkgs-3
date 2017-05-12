From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] taiga-front-dist: init at 3.1.0-stable
Date: Fri, 12 May 2017 19:03:11 +0000
Message-ID: <25744.patch.557118a5192d@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/557118a5192d67d1abdec4802250ed946ff7020f
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/taiga/taiga-front-dist.nix       | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/web-apps/taiga/taiga-front-dist.nix

diff --git a/pkgs/servers/web-apps/taiga/taiga-front-dist.nix b/pkgs/servers/web-apps/taiga/taiga-front-dist.nix
new file mode 100644
index 000000000000..8af16b43b962
--- /dev/null
+++ b/pkgs/servers/web-apps/taiga/taiga-front-dist.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "taiga-front-dist-${version}";
+  version = "3.1.0-stable";
+
+  src = fetchFromGitHub {
+    owner = "taigaio";
+    repo = "taiga-front-dist";
+    rev = "${version}";
+    sha256 = "0p9ls2jnqkfb7n345x8yv03ayxa3l9kwgq5mdqaq829gkbkg10ll";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out/
+  '';
+
+  meta = {
+    description = "Project management web application with scrum in mind! Built on top of Django and AngularJS (Front)";
+    inherit (src.meta) homepage;
+    license = stdenv.lib.licenses.agpl3;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fac1be85085..40de71ea191d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11299,6 +11299,8 @@ with pkgs;
 
   shaarli-material = callPackage ../servers/web-apps/shaarli/material-theme.nix { };
 
+  taiga-front-dist = callPackage ../servers/web-apps/taiga/taiga-front-dist.nix { };
+
   axis2 = callPackage ../servers/http/tomcat/axis2 { };
 
   unifi = callPackage ../servers/unifi { };
