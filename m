From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kwayland-integration: init at 5.6
Date: Thu, 07 Apr 2016 15:28:09 +0000
Message-ID: <14517.patch.e36a7fc50dd3@nixpkgs.nixlore.dev>
In-Reply-To: <14517@nixpkgs.nixlore.dev>
References: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517/commits/e36a7fc50dd3285d0cbf243f317458aab22a3e8f
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma-5.6/default.nix      |  1 +
 .../kde-5/plasma-5.6/kwayland-integration.nix   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/plasma-5.6/kwayland-integration.nix

diff --git a/pkgs/desktops/kde-5/plasma-5.6/default.nix b/pkgs/desktops/kde-5/plasma-5.6/default.nix
index c9fcbdd8e6a0..c93139912072 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/default.nix
@@ -64,6 +64,7 @@ let
     ksshaskpass = callPackage ./ksshaskpass.nix {};
     ksysguard = callPackage ./ksysguard.nix {};
     kwayland = callPackage ./kwayland.nix {};
+    kwayland-integration = callPackage ./kwayland-integration.nix {};
     kwin = callPackage ./kwin {};
     kwrited = callPackage ./kwrited.nix {};
     libkscreen = callPackage ./libkscreen {};
diff --git a/pkgs/desktops/kde-5/plasma-5.6/kwayland-integration.nix b/pkgs/desktops/kde-5/plasma-5.6/kwayland-integration.nix
new file mode 100644
index 000000000000..f8e339d134ef
--- /dev/null
+++ b/pkgs/desktops/kde-5/plasma-5.6/kwayland-integration.nix
@@ -0,0 +1,17 @@
+{ plasmaPackage
+, extra-cmake-modules
+, wayland
+, kwayland
+, kidletime
+, kwindowsystem
+}:
+
+plasmaPackage {
+  name = "kwayland-integration";
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    wayland kwayland kidletime kwindowsystem
+  ];
+}
