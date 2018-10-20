From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gyp: add Xcode 10 support
Date: Sat, 20 Oct 2018 05:35:59 +0000
Message-ID: <48737.patch.d954764fca76@nixpkgs.nixlore.dev>
In-Reply-To: <48737@nixpkgs.nixlore.dev>
References: <48737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48737/commits/d954764fca763edc41e112c06aa8892f246238a2
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gyp/xcode-10.patch | 11 +++++++++++
 pkgs/top-level/python-packages.nix                 |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/python-modules/gyp/xcode-10.patch

diff --git a/pkgs/development/python-modules/gyp/xcode-10.patch b/pkgs/development/python-modules/gyp/xcode-10.patch
new file mode 100644
index 000000000000..e0a520c2079a
--- /dev/null
+++ b/pkgs/development/python-modules/gyp/xcode-10.patch
@@ -0,0 +1,11 @@
+--- a/pylib/gyp/xcode_emulation.py
++++ b/pylib/gyp/xcode_emulation.py
+@@ -1248,7 +1248,7 @@ def XcodeVersion():
+   except:
+     version = CLTVersion()
+     if version:
+-      version = re.match(r'(\d\.\d\.?\d*)', version).groups()[0]
++      version = re.match(r'(\d+\.\d+\.?\d*)', version).groups()[0]
+     else:
+       raise GypError("No Xcode or CLT version detected!")
+     # The CLT has no build information, so we return an empty string.
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04b75871559b..ce69f09a6da2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5709,6 +5709,7 @@ in {
     patches = optionals pkgs.stdenv.isDarwin [
       ../development/python-modules/gyp/no-darwin-cflags.patch
       ../development/python-modules/gyp/no-xcode.patch
+      ../development/python-modules/gyp/xcode-10.patch
     ];
 
     disabled = isPy3k;
