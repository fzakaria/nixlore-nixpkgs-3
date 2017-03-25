From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss2email: init at 3.9
Date: Sat, 25 Mar 2017 17:48:17 +0000
Message-ID: <24330.patch.7c7e94208831@nixpkgs.nixlore.dev>
In-Reply-To: <24330@nixpkgs.nixlore.dev>
References: <24330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24330/commits/7c7e94208831d388f1fd43f85fbec3783cb9a687
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  2 ++
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7970732ce3f6..6baaff0c59cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18049,6 +18049,8 @@ with pkgs;
 
   rss-glx = callPackage ../misc/screensavers/rss-glx { };
 
+  rss2email = python3Packages.rss2email;
+
   runit = callPackage ../tools/system/runit { };
 
   refind = callPackage ../tools/bootloaders/refind { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bc3732d9f0d..2b6b2ba690a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31828,6 +31828,28 @@ EOF
     };
   };
 
+  rss2email = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "rss2email";
+    version = "3.9";
+
+    disabled = pythonOlder "3.2";
+
+    propagatedBuildInputs = with self; [ feedparser beautifulsoup4 html2text ];
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/r/rss2email/${name}.tar.gz";
+      sha256 = "02wj9zhmc2ym8ba1i0z9pm1c622z2fj7fxwagnxbvpr1402ahmr5";
+    };
+
+    meta = {
+      description = "A tool that converts RSS/Atom newsfeeds to email.";
+      homepage = "https://pypi.python.org/pypi/rss2email";
+      license = licenses.gpl2;
+      maintainers = with maintainers; [ jb55 ];
+    };
+  };
+
   yapf = buildPythonPackage rec {
     name = "yapf-${version}";
     version = "0.11.0";
