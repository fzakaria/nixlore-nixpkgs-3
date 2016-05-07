From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] org-packages 2016-05-07
Date: Sat, 07 May 2016 20:11:53 +0000
Message-ID: <15295.patch.525cf616f4da@nixpkgs.nixlore.dev>
In-Reply-To: <15295@nixpkgs.nixlore.dev>
References: <15295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15295/commits/525cf616f4da8dfbd305cb0c4c01cc091c230ee2
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/org-generated.nix     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs-modes/org-generated.nix

diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
new file mode 100644
index 000000000000..00b80aba9a36
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/org-generated.nix
@@ -0,0 +1,28 @@
+{ callPackage }: {
+    org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+        pname = "org";
+        version = "20160502";
+        src = fetchurl {
+          url = "http://orgmode.org/elpa/org-20160502.tar";
+          sha256 = "0ranc2qiw6g6qja0jh1dvh06k6waagkiir2q2zla5d54brw4fg5a";
+        };
+        packageRequires = [];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/org.html";
+          license = lib.licenses.free;
+        };
+      }) {};
+    org-plus-contrib = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+        pname = "org-plus-contrib";
+        version = "20160502";
+        src = fetchurl {
+          url = "http://orgmode.org/elpa/org-plus-contrib-20160502.tar";
+          sha256 = "1znqh4pp9dlqmmdjhgy6vb880hq3cl4q6nmv48x8n5may159mvm0";
+        };
+        packageRequires = [];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/org-plus-contrib.html";
+          license = lib.licenses.free;
+        };
+      }) {};
+  }
\ No newline at end of file
