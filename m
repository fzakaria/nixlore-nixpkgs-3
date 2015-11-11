From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] steam-runtime: init at 2014-04-15
Date: Wed, 11 Nov 2015 12:13:15 +0000
Message-ID: <10966.patch.303ccd17907b@nixpkgs.nixlore.dev>
In-Reply-To: <10966@nixpkgs.nixlore.dev>
References: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966/commits/303ccd17907becf5501d44fd34eb10bf099b3b5a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bd78123f3d6e74db310eeafbd438bb41f104669)
---
 pkgs/games/steam/runtime.nix    | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/games/steam/runtime.nix

diff --git a/pkgs/games/steam/runtime.nix b/pkgs/games/steam/runtime.nix
new file mode 100644
index 000000000000..9c6b07fa1245
--- /dev/null
+++ b/pkgs/games/steam/runtime.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "steam-runtime-${version}";
+  version = "2014-04-15";
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  src = fetchurl {
+    url = "http://media.steampowered.com/client/runtime/steam-runtime-release_${version}.tar.xz";
+    sha256 = "0i6xp81rjbfn4664h4mmvw0xjwlwvdp6k7cc53jfjadcblw5cf99";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "The official runtime used by Steam";
+    homepage = http://store.steampowered.com/;
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ hrdinka ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe8529adadf6..0862ea81672b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13927,6 +13927,8 @@ let
     withRuntime = config.steam.withRuntime or true;
   };
 
+  steam-runtime = callPackage ../games/steam/runtime.nix { };
+
   stuntrally = callPackage ../games/stuntrally { };
 
   superTux = callPackage ../games/super-tux { };
