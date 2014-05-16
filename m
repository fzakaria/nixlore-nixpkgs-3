From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] reattach-to-user-namespace
Date: Fri, 16 May 2014 23:30:34 +0000
Message-ID: <2672.patch.dcaee71d6036@nixpkgs.nixlore.dev>
In-Reply-To: <2672@nixpkgs.nixlore.dev>
References: <2672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2672/commits/dcaee71d603635c42e233bfae031223e77d91491
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../reattach-to-user-namespace/default.nix    | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix

diff --git a/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix b/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
new file mode 100644
index 000000000000..b87054fa8a3d
--- /dev/null
+++ b/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
@@ -0,0 +1,34 @@
+{ fetchurl, stdenv }:
+
+stdenv.mkDerivation rec {
+  name = "reattach-to-user-namespace-2.2";
+
+  src = fetchurl {
+    url = "https://github.com/ChrisJohnsen/tmux-MacOSX-pasteboard/archive/v2.2.tar.gz";
+    sha256 = "02xd0lbjhv5ilj1mds6gr65023vghsz6v2c9r87d9bid3cvsb9s3";
+  };
+
+  buildPhase = ''
+    make reattach-to-user-namespace ARCHES=x86_64
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin;
+    cp reattach-to-user-namespace $out/bin/reattach-to-user-namespace;
+  '';
+
+  preCheck = ''
+    make test ARCHES=x86_64;
+  '';
+
+  checkPhase = ''
+    ./test;
+  '';
+
+  meta = {
+    description = "Enable programs inside tmux to use the system pasteboard.";
+    homepage = https://github.com/ChrisJohnsen/tmux-MacOSX-pasteboard;
+    platforms = stdenv.lib.platforms.darwin;
+    maintainers = with stdenv.lib.maintainers; [ joelteon ];
+  };
+}
