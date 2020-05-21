From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] day-night-plasma-wallpapers: Init
Date: Thu, 21 May 2020 20:34:13 +0000
Message-ID: <88542.patch.537810e12293@nixpkgs.nixlore.dev>
In-Reply-To: <88542@nixpkgs.nixlore.dev>
References: <88542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88542/commits/537810e122937f3814b3ede1e3da1d299d66e720
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../day-night-plasma-wallpapers/default.nix   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/applications/graphics/day-night-plasma-wallpapers/default.nix

diff --git a/pkgs/applications/graphics/day-night-plasma-wallpapers/default.nix b/pkgs/applications/graphics/day-night-plasma-wallpapers/default.nix
new file mode 100644
index 000000000000..7af342f8be83
--- /dev/null
+++ b/pkgs/applications/graphics/day-night-plasma-wallpapers/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qttools
+, coreutils
+}:
+stdenv.mkDerivation rec {
+
+  pname = "day-night-plasma-wallpapers";
+  version = "unstable";
+
+  src = fetchFromGitHub {
+    owner = "SCOTT-HAMILTON";
+    repo = "Day-night-plasma-wallpapers";
+    rev = "59311ffd7f5861a447cec53d17873150628a8815";
+    sha256 = "1km2qp6bx76vfwg3s1wk8phmrrx7cdzqp8h2i99rmw805ky32ch5";
+  };
+
+  buildInputs = [ qttools ];
+
+  installPhase = ''
+    install -Dm 555 update-day-night-plasma-wallpapers.sh $out/bin/update-day-night-plasma-wallpapers.sh
+    install -D macOS-Mojave-Light/macOS-Mojave-Day-wallpaper.jpg $out/usr/share/wallpapers/macOS-Mojave-Light/macOS-Mojave-Day-wallpaper.jpg
+    install -D macOS-Mojave-Night/macOS-Mojave-Night-wallpaper.jpg $out/usr/share/wallpapers/macOS-Mojave-Night/macOS-Mojave-Night-wallpaper.jpg
+  '';
+
+  meta = {
+    description = "KDE Plasma utility to automatically change to a night wallpaper when the sun is reaching sunset.";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/SCOTT-HAMILTON/Day-night-plasma-wallpapers";
+    maintainers = with lib.maintainers; [ shamilton ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
