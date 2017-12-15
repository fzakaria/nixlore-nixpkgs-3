From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notary: init at 0.5.1
Date: Fri, 15 Dec 2017 14:56:29 +0000
Message-ID: <32712.patch.843ea6b57ddd@nixpkgs.nixlore.dev>
In-Reply-To: <32712@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712/commits/843ea6b57ddd6f052c4dc86fcaa2b92236c44654
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/tools/security/notary/default.nix | 44 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/security/notary/default.nix

diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
new file mode 100644
index 000000000000..b0c0ef02461d
--- /dev/null
+++ b/pkgs/tools/security/notary/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchgit, buildGoPackage, git, libtool }:
+
+buildGoPackage rec {
+  name = "notary-${version}";
+  version = "0.5.1";
+  gitcommit = "9211198";
+
+  src = fetchgit {
+    url = "https://github.com/theupdateframework/notary";
+    rev = "refs/tags/v${version}";
+    sha256 = "1iybkwvl7021g7kklqybrip8d7hsvvqggpb19yx9kjjisasi2dw6";
+    leaveDotGit = true;
+  };
+
+  buildInputs = [ git libtool ];
+
+  goPackagePath = "github.com/docker/notary";
+  buildPhase = ''
+    cd go/src/github.com/docker/notary
+    make GITCOMMIT=${gitcommit} client
+  '';
+
+  installPhase = ''
+    mkdir -p $bin/bin
+    cp bin/notary $bin/bin/notary
+  '';
+
+  meta = with stdenv.lib; {
+      description = " Notary is a project that allows anyone to have trust over arbitrary collections of data";
+      longDescription = ''
+        The Notary project comprises a server and a client for running and interacting with trusted collections. See the service architecture documentation for more information.
+
+        Notary aims to make the internet more secure by making it easy for people to publish and verify content. We often rely on TLS to secure our communications with a web server which is inherently flawed, as any compromise of the server enables malicious content to be substituted for the legitimate content.
+
+        With Notary, publishers can sign their content offline using keys kept highly secure. Once the publisher is ready to make the content available, they can push their signed trusted collection to a Notary Server.
+
+        Consumers, having acquired the publisher's public key through a secure channel, can then communicate with any notary server or (insecure) mirror, relying only on the publisher's key to determine the validity and integrity of the received content.
+      '';
+      license = licenses.asl20;
+      homepage = https://github.com/theupdateframework/notary;
+      maintainers = with maintainers; [ vdemeester ];
+      platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7512da925b86..793e40694771 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3707,6 +3707,8 @@ with pkgs;
 
   nnn = callPackage ../applications/misc/nnn { };
 
+  notary = callPackage ../tools/security/notary { };
+
   notify-osd = callPackage ../applications/misc/notify-osd { };
 
   nox = callPackage ../tools/package-management/nox {
