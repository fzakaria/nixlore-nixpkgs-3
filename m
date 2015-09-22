From: "Martin Klepsch" <martinklepsch@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix saws deps
Date: Tue, 22 Sep 2015 22:01:55 +0000
Message-ID: <10007.patch.0f13ed66d5ba@nixpkgs.nixlore.dev>
In-Reply-To: <10007@nixpkgs.nixlore.dev>
References: <10007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10007/commits/0f13ed66d5ba77cd8622946a2caccee3f90043b6
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd9df3a202c2..1e086f55027f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18197,8 +18197,18 @@ let
       url = "https://pypi.python.org/packages/source/s/saws/saws-0.1.1.tar.gz";
       md5 = "e81437360466216a41db6c78d9b46aae";
     };
-    disabled = isPyPy;
-    propagatedBuildInputs = with self; [ awscli pygments six prompt_toolkit ordereddict ];
+
+    propagatedBuildInputs = with self; [ awscli pygments six prompt_toolkit fuzzyfinder configobj click ]
+        ++ (optionals (pythonOlder "3.4") [ enum34 ])
+        ++ (optionals (pythonOlder "2.7") [ ordereddict ]);
+
+    # this should be fixed upstream see:
+    # https://github.com/donnemartin/saws/issues/22
+    preConfigure = ''
+      sed -i '/ordereddict/d' setup.py
+      sed -i '/enum34/d' setup.py
+    '';
+
     meta = {
       description = "SAWS: A Supercharged AWS Command Line Interface (CLI)";
       homepage = "https://github.com/donnemartin/saws";
