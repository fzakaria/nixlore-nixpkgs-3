From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] pythonPackages.ws4py: git-20130303 -> 0.3.5
Date: Wed, 25 Jan 2017 21:58:17 +0000
Message-ID: <22147.patch.786d6dbadd8d@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/786d6dbadd8dcc57cdf2588c35f453befeb79a46
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60df47341d89..62c114df3e99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28816,14 +28816,13 @@ EOF
   };
 
   ws4py = buildPythonPackage rec {
+    pname = "ws4py";
+    version = "0.3.5";
     name = "ws4py-${version}";
 
-    version = "git-20130303";
-
-    src = pkgs.fetchgit {
-      url = "https://github.com/Lawouach/WebSocket-for-Python.git";
-      rev = "ace276500ca7e4c357595e3773be151d37bcd6e2";
-      sha256 = "1g7nmhjjxjf6vx75dyzns8bpid3b5i02kakk2lh1i297b5rw2rjq";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/w/${pname}/${name}.tar.gz";
+      sha256 = "1af79v1lh2njip4zmkm45772wp6nns7a6hk1d80adxi7423lmk64";
     };
 
     # python zip complains about old timestamps
