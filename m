From: "robberer" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_The_old_=E2=80=9Ckdnssd=E2=80=9D_package_is_now_cal?= =?utf-8?q?led_=E2=80=9Czeroconf-ioslave=E2=80=9D.?=
Date: Thu, 24 Apr 2014 12:51:29 +0000
Message-ID: <2370.patch.a487d156bb77@nixpkgs.nixlore.dev>
In-Reply-To: <2370@nixpkgs.nixlore.dev>
References: <2370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2370/commits/a487d156bb77be76fb70ef817f577f675b43fd05
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-4.12/kde-package/4.12.4.nix          | 2 +-
 pkgs/desktops/kde-4.12/kdenetwork/kdnssd.nix           | 9 ---------
 pkgs/desktops/kde-4.12/kdenetwork/zeroconf-ioslave.nix | 9 +++++++++
 3 files changed, 10 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/desktops/kde-4.12/kdenetwork/kdnssd.nix
 create mode 100644 pkgs/desktops/kde-4.12/kdenetwork/zeroconf-ioslave.nix

diff --git a/pkgs/desktops/kde-4.12/kde-package/4.12.4.nix b/pkgs/desktops/kde-4.12/kde-package/4.12.4.nix
index a007957cf0cd..9b5a53cee48d 100644
--- a/pkgs/desktops/kde-4.12/kde-package/4.12.4.nix
+++ b/pkgs/desktops/kde-4.12/kde-package/4.12.4.nix
@@ -220,7 +220,7 @@ modules=[
   pkgs=[
     { name="kdenetwork-filesharing"; sane="kdenetwork_filesharing"; }
     { name="kdenetwork-strigi-analyzers"; sane="kdenetwork_strigi_analyzers"; }
-    { name="kdnssd";  }
+    { name="zeroconf-ioslave";  }
     { name="kget";  }
     { name="kopete";  }
     { name="kppp";  }
diff --git a/pkgs/desktops/kde-4.12/kdenetwork/kdnssd.nix b/pkgs/desktops/kde-4.12/kdenetwork/kdnssd.nix
deleted file mode 100644
index f65960cc337b..000000000000
--- a/pkgs/desktops/kde-4.12/kdenetwork/kdnssd.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ kde, kdelibs }:
-
-kde {
-  buildInputs = [ kdelibs ];
-
-  meta = {
-    description = "KDE tool that monitors the network for DNS-SD services";
-  };
-}
diff --git a/pkgs/desktops/kde-4.12/kdenetwork/zeroconf-ioslave.nix b/pkgs/desktops/kde-4.12/kdenetwork/zeroconf-ioslave.nix
new file mode 100644
index 000000000000..f65960cc337b
--- /dev/null
+++ b/pkgs/desktops/kde-4.12/kdenetwork/zeroconf-ioslave.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE tool that monitors the network for DNS-SD services";
+  };
+}
