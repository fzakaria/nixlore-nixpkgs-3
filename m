From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feed2mail: init at 2020-03-10
Date: Tue, 10 Mar 2020 18:30:38 +0000
Message-ID: <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
In-Reply-To: <82268@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268/commits/e2d1890b08f6d477d9facf316c47bd586d53fb82
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/misc/feed2mail/default.nix | 40 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/misc/feed2mail/default.nix

diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
new file mode 100644
index 000000000000..cdf99d9d70f4
--- /dev/null
+++ b/pkgs/tools/misc/feed2mail/default.nix
@@ -0,0 +1,40 @@
+{ lib, python2Packages, fetchFromGitHub
+, configurationString ? null
+}:
+
+
+assert lib.asserts.assertMsg ( configurationString != null )
+  "You need to pass a configuration string to the feed2mail  package";
+
+let
+  configFile = builtins.toFile "feed2mail-config" configurationString;
+in
+python2Packages.buildPythonApplication rec {
+  pname = "feed2mail";
+  version = "2020-03-10";
+
+  src = fetchFromGitHub {
+    owner = "jonashaag";
+    repo = pname;
+    rev = "facd4d207bd7332f06b46b59a190710affa6c493";
+    sha256 = "0md75l93s03zxza8gmlqa9a9z88474wkk33h84wd7p9f91gvi0k3";
+  };
+
+  propagatedBuildInputs = with python2Packages; [ html2text feedparser ];
+  installPhase = ''
+    mkdir -p $out/bin/
+
+    # hackedy hack
+    echo "#!/usr/bin/env python" | cat - feed2mail.py > $out/bin/feed2mail.py
+    ln -s ${configFile} $out/bin/config.py
+
+    chmod +x $out/bin/feed2mail.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/jonashaag/feed2mail";
+    description = "not-that-messy rss2email clone";
+    license = licenses.isc;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..c23e70c622be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -327,6 +327,8 @@ in
 
   fet-sh = callPackage ../tools/misc/fet-sh { };
 
+  feed2mail = callPackage ../tools/misc/feed2mail { };
+
   fetchbower = callPackage ../build-support/fetchbower {
     inherit (nodePackages) bower2nix;
   };
