From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] pythonPackages.nikola: init -> 7.8.3
Date: Wed, 25 Jan 2017 21:58:19 +0000
Message-ID: <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/5b752476ef9858cdbc9982c53b530f37402c6e83
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 451bea85a104..8aeafc66029f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14651,6 +14651,36 @@ in {
     };
   };
 
+  nikola = buildPythonPackage rec {
+    pname = "Nikola";
+    name = "${pname}-${version}";
+
+    version = "7.8.3";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/N/${pname}/${name}.tar.gz";
+      sha256 = "12kcnvwy9dr194riji6iird1zpdcv252d19lfvabr39rsi9658jl";
+    };
+
+    meta = {
+      description = "A static content management system";
+      homepage    = "https://www.getnikola.com/";
+      license     = "MIT";
+      maintainers = with maintainers; [ ];
+    };
+
+    # No tests included in archive
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [
+      markdown jinja2 husl pyphen micawber pygal typogrify phpserialize
+      webassets notebook ipykernel ghp-import2 ws4py watchdog pillow
+      Yapsy pyrss2gen piexif doit natsort blinker Mako unidecode
+      dateutil Logbook
+    ];
+  };
+
+
   nototools = buildPythonPackage rec {
     version = "git-2016-03-25";
     name = "nototools-${version}";
