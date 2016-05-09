From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage does not seem to be verifying the sha256 checksum
Date: Mon, 09 May 2016 02:44:21 +0000
Message-ID: <15311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15311
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was trying to add `python-datetime_2_2` package to `pkgs/top-level/python-packages.nix`. To do that, I copied `python-datetime_2_1` declaration, and changed the version in the name. I discovered that even if I did not correct the sha256 key, the package gets installed. For some reason, I can only use the keys from previous `python-datetime_x_y` packages -- see commented out shas.
### Steps to reproduce

Apply the below patch, and run `nix-env -f $MYPKGS -i python2.7-dateutil-2.2` this should install the correct version of datetime util. Now comment out the current sha, and uncomment one of the commented sha. If you try to unistall and install again, with the changed sha, it will allow it.

```
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 297dfae..07052a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4750,6 +4750,29 @@ in modules // {
     };
   });

+  # csvkit 0.9.1 needs dateutil==2.2
+  dateutil_2_2 = buildPythonPackage (rec {
+    name = "dateutil-2.2";
+
+    propagatedBuildInputs = with self; [ self.six ];
+
+    buildInputs = [ pkgs.glibcLocales ];
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/python-dateutil/python-${name}.tar.gz";
+      #sha256 = "02dhw57jf5kjcp7ng1if7vdrbnlpb9yjmz7wygwwvf3gni4766bg";
+      #sha256 = "1vlx0lpsxjxz64pz87csx800cwfqznjyr2y7nk3vhmzhkwzyqi2c";
+      sha256 = "0s74ad6r789810s10dxgvaf48ni6adac2icrdad34zxygqq6bj7f";
+  
+    };
+
+    meta = {
+      description = "Powerful extensions to the standard datetime module";
+      homepage = http://pypi.python.org/pypi/python-dateutil;
+      license = "BSD-style";
+    };
+  });
+
   # Buildbot 0.8.7p1 needs dateutil==1.5
   dateutil_1_5 = buildPythonPackage (rec {
     name = "dateutil-1.5";

```
## Technical details
- System: `16.03.714.69420c5 (Emu)`
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.657.0c12bab"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15311
