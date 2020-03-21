From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigbluebutton: init at 2.2.2
Date: Sat, 21 Mar 2020 12:36:18 +0000
Message-ID: <83072.patch.1e65c56299f7@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072/commits/1e65c56299f7f8a33763a06956a82d3ba31e9471
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bigbluebutton/default.nix | 38 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/bigbluebutton/default.nix

diff --git a/pkgs/servers/bigbluebutton/default.nix b/pkgs/servers/bigbluebutton/default.nix
new file mode 100644
index 000000000000..d835f0d3a092
--- /dev/null
+++ b/pkgs/servers/bigbluebutton/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, gradle }:
+
+stdenv.mkDerivation rec {
+  pname = "bigbluebutton";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "bigbluebutton";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1rrf0d6hcnz5f6pday3r3pxn9yjgaram3fq260ya4scxcymd416h";
+  };
+
+  nativeBuildInputs = [ gradle ];
+
+  # See the build script:
+  # https://github.com/bigbluebutton/bigbluebutton/blob/develop/bbb.sh
+  buildPhase = ''
+    pushd bigbluebutton-apps
+    gradle --offline resolveDeps
+    gradle --offline clean war deploy
+    popd
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Web conferencing system designed for online learning";
+    homepage = "https://bigbluebutton.org/";
+    # There seems to be different licenses in the repo:
+    # https://github.com/bigbluebutton/bigbluebutton/search?q=license&unscoped_q=license
+    #
+    # On the other hand, it is said here that the license is LGPL (which
+    # version?): https://bigbluebutton.org/open-source-license/
+    #
+    # At least these licenses could be found in the source files:
+    license = with licenses; [ gpl3 asl20 lgpl3Plus gpl2Plus mit ];
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57830fcea6f4..29a87fdb0772 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15274,6 +15274,8 @@ in
 
   bftpd = callPackage ../servers/ftp/bftpd {};
 
+  bigbluebutton = callPackage ../servers/bigbluebutton { };
+
   bind = callPackage ../servers/dns/bind { };
   dnsutils = bind.dnsutils;
 
