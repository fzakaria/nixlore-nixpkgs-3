From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: mutt-ics: Init at 2020-02-26
Date: Wed, 26 Feb 2020 11:57:36 +0000
Message-ID: <81111.patch.49427b5ebeee@nixpkgs.nixlore.dev>
In-Reply-To: <81111@nixpkgs.nixlore.dev>
References: <81111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81111/commits/49427b5ebeee35f08b375e49fe3cfa102ebf36dd
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../mailreaders/mutt-ics/default.nix          | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/mutt-ics/default.nix

diff --git a/pkgs/applications/networking/mailreaders/mutt-ics/default.nix b/pkgs/applications/networking/mailreaders/mutt-ics/default.nix
new file mode 100644
index 000000000000..f195a7e7d088
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mutt-ics/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname   = "mutt-ics";
+  version = "2020-02-26";
+
+  src = fetchFromGitHub {
+    owner = "dmedvinsky";
+    repo = pname;
+    rev = "ac54116be429cb92230f03ec8d3cdbdceaf8f008";
+    sha256 = "1ppy94k87q7nfpxmajry1mn42c960n8zd9ka10g1jfjwkby2rmp8";
+  };
+
+  buildInputs = with python3Packages; [
+    icalendar
+    dateutil
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Simple viewer for ics in mutt";
+    homepage = https://github.com/dmedvinsky/mutt-ics;
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93ce705a5df2..0286ef1e842c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20557,6 +20557,8 @@ in
     withSidebar = true;
   };
 
+  mutt-ics = callPackage ../applications/networking/mailreaders/mutt-ics { };
+
   mwic = callPackage ../applications/misc/mwic {
     pythonPackages = python3Packages;
   };
