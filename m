From: =?utf-8?q?David_P=C3=A4tzel?= <david.a.paetzel+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urlscan: init at 0.8.3
Date: Sun, 23 Oct 2016 14:42:16 +0000
Message-ID: <19801.patch.afbfb4104ca8@nixpkgs.nixlore.dev>
In-Reply-To: <19801@nixpkgs.nixlore.dev>
References: <19801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19801/commits/afbfb4104ca8fc819dabf83948ca9a87d979879b
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 pkgs/applications/misc/urlscan/default.nix | 25 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  1 +
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/urlscan/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 309a35bcaf20..9702ab6d04fe 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -123,6 +123,7 @@
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
   dochang = "Desmond O. Chang <dochang@gmail.com>";
   doublec = "Chris Double <chris.double@double.co.nz>";
+  dpaetzel = "David Pätzel <david.a.paetzel@gmail.com>";
   drets = "Dmytro Rets <dmitryrets@gmail.com>";
   drewkett = "Andrew Burkett <burkett.andrew@gmail.com>";
   ebzzry = "Rommel Martinez <ebzzry@gmail.com>";
diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
new file mode 100644
index 000000000000..2d01d203ba1e
--- /dev/null
+++ b/pkgs/applications/misc/urlscan/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, isPy35, fetchFromGitHub, urwid }:
+
+buildPythonPackage rec {
+  name = "urlscan-${version}";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "firecat53";
+    repo = "urlscan";
+    rev = version;
+    # (equivalent but less nice(?): rev = "00333f6d03bf3151c9884ec778715fc605f58cc5")
+    sha256 = "0l40anfznam4d3q0q0jp2wwfrvfypz9ppbpjyzjdrhb3r2nizb0y";
+  };
+
+  propagatedBuildInputs = [ urwid ];
+
+  # FIXME doesn't work with 2.7; others than 2.7 and 3.5 were not tested (yet)
+  disabled = ! isPy35;
+
+  meta = with stdenv.lib; {
+    description = "Mutt and terminal url selector (similar to urlview)";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.dpaetzel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b24a12051b9..a6cb0fa8c677 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -30753,4 +30753,5 @@ in modules // {
     };
   };
 
+  urlscan = callPackage ../applications/misc/urlscan { };
 }
