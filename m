From: "Michiel Leenaars" <michiel@staff.isoc.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: init at git today
Date: Mon, 15 Feb 2016 13:48:07 +0000
Message-ID: <13008.patch.f9645abfb193@nixpkgs.nixlore.dev>
In-Reply-To: <13008@nixpkgs.nixlore.dev>
References: <13008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13008/commits/f9645abfb193ea39bf77036c891c9f868b9779f5
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5694d65a0163..ead60a1051b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6039,6 +6039,36 @@ in modules // {
     };
   };
 
+  khal = buildPythonPackage rec {
+    version = "20160215-git";
+    pname = "khal";
+    name = "${pname}-${version}";
+    disabled = (!isPy3k);
+
+    src = pkgs.fetchFromGitHub {
+      owner = "geier";
+      repo = "${pname}";
+      rev = "f4059cd2813a3e86ed96a298d629e77abfc14b34";
+      # For latest released version: rev = "v${version}";
+      sha256 = "1jjgrrylraqzk3n97hay4gj00ky6vlvkfaapfgqlbcxyq30j24vq";
+    };
+
+    buildInputs = with self; [ lxml ];
+
+    meta = {
+      description = "Standards based CLI (console) calendar program, able to synchronize with CalDAV servers";
+      homepage = "http://lostpackets.de/khal/";
+      license = licenses.mit;
+      maintainers = with maintainers; [ ];
+      platforms = platforms.all;
+      longDescription = ''
+        khal is a command line utility with which you can view and edit calendars. By using vdirsyncher
+        this includes remote calendars through the CalDAV protocol.
+      ''; 
+    };
+  };
+
+
   ledger-autosync = buildPythonPackage rec {
     name = "ledger-autosync-${version}";
     version = "0.2.3";
