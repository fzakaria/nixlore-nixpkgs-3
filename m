From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify-client: init at 2.1.1
Date: Sat, 28 Sep 2019 16:25:54 +0000
Message-ID: <69869.patch.3569ff5b5377@nixpkgs.nixlore.dev>
In-Reply-To: <69869@nixpkgs.nixlore.dev>
References: <69869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69869/commits/3569ff5b53777127bed921d52777b99177994852
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/gotify-client/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/networking/gotify-client/default.nix

diff --git a/pkgs/applications/networking/gotify-client/default.nix b/pkgs/applications/networking/gotify-client/default.nix
new file mode 100644
index 000000000000..19710f3130ab
--- /dev/null
+++ b/pkgs/applications/networking/gotify-client/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  version = "2.1.1";
+  pname = "gotify-client";
+
+  src = fetchFromGitHub {
+    owner = "gotify";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "131gs6xzfggnrzq5jgyky23zvcmhx3q3hd17xvqxd02s2i9x1mg4";
+  };
+
+  modSha256 = "1lrsg33zd7m24za2gv407hz02n3lmz9qljfk82whlj44hx7kim1z";
+
+  # Based on upstream's makefile
+  buildPhase = ''
+    go build -ldflags="-X main.Version=${version}" cli.go
+  '';
+  installPhase = ''
+    mkdir -p ${placeholder "out"}/bin/
+    cp cli ${placeholder "out"}/bin/gotify-cli
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A command line interface for pushing messages to gotify/server";
+    homepage = "https://github.com/gotify/cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.all;
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a078c813f7c0..8831cda59749 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9641,6 +9641,8 @@ in
 
   gotty = callPackage ../servers/gotty { };
 
+  gotify-client = callPackage ../applications/networking/gotify-client { };
+
   gputils = callPackage ../development/tools/misc/gputils { };
 
   gradleGen = callPackage ../development/tools/build-managers/gradle {
