From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zemeroth: init at 0.6.0
Date: Fri, 04 Oct 2019 21:39:22 +0000
Message-ID: <70420.patch.2789402a2a1e@nixpkgs.nixlore.dev>
In-Reply-To: <70420@nixpkgs.nixlore.dev>
References: <70420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70420/commits/2789402a2a1e4520d1a2629c3112184ec700508e
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zemeroth/default.nix | 136 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |   2 +
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/games/zemeroth/default.nix

diff --git a/pkgs/games/zemeroth/default.nix b/pkgs/games/zemeroth/default.nix
new file mode 100644
index 000000000000..05ae5aeb4337
--- /dev/null
+++ b/pkgs/games/zemeroth/default.nix
@@ -0,0 +1,136 @@
+{ stdenv
+, fetchFromGitHub
+, runCommand
+, rustPlatform
+, pkgconfig
+, makeWrapper
+, makeDesktopItem
+, alsaLib
+, libGL
+, libGLU
+, libglvnd
+, libpthreadstubs
+, libSM
+, udev
+, libX11
+, libXaw
+, libxcb
+, libXcomposite
+, libXcursor
+, libXdmcp
+, libXext
+, libXi
+, libXinerama
+, libXmu
+, libXrandr
+, libXrender
+, libXv
+, libXxf86vm
+, addOpenGLRunpath
+, patchelf
+, xorg
+, fontconfig
+, dbus
+}:
+
+let
+  pname = "zemeroth";
+  version = "0.6.0";
+  source = fetchFromGitHub {
+    owner = "ozkriff";
+    repo = "zemeroth";
+    rev = "v${version}";
+    sha256 = "0w0g8pv43m9w0plwiwjf3lwz01qisag6apqf9b87x5mgg41a33wi";
+  };
+  assets = fetchFromGitHub {
+    owner = "ozkriff";
+    repo = "zemeroth_assets";
+    rev = "56b620664a25c8747b33d20f3b91433a0717bcf2";
+    sha256 = "0japybbfrdxi3l3xmr1mv3d0jlbnf8461pvhnwb9g9mh9npl5zis";
+  };
+  desktopFile = makeDesktopItem {
+    name = "zemeroth";
+    exec = "%out%/bin/zemeroth";
+    comment = "A 2d turn-based tactical game";
+    desktopName = "Zemeroth";
+    categories = "Game;";
+  };
+  ld_library_path = builtins.concatStringsSep ":" [
+    "${stdenv.cc.cc.lib}/lib64"
+    (stdenv.lib.makeLibraryPath [
+      addOpenGLRunpath.driverLink
+    ])
+  ];
+in
+
+rustPlatform.buildRustPackage rec {
+  inherit pname;
+  inherit version;
+
+  src =
+    runCommand "${pname}-${version}-src" {} ''
+      cp -R ${source} $out
+      chmod +w $out
+      mkdir -p $out/assets
+      cp -R ${assets}/* $out/assets/
+      cp -R ${assets}/.checksum* $out/assets/
+    '';
+
+  cargoBuildFlags = [ "-vv" ];
+  # "--cfg feature=\"cargo:rustc-link-search=native=${ld_library_path}\"" ];
+  cargoSha256 = "1731cnpwk8108c3vk8c789mb2bvz0wgk1dvl5a3r2v11q35172b4";
+
+  nativeBuildInputs = [
+    pkgconfig
+    addOpenGLRunpath
+    makeWrapper
+    patchelf
+  ];
+  buildInputs = [
+    alsaLib
+    libGL
+    libGLU
+    libglvnd
+    libpthreadstubs
+    libSM
+    udev
+    libX11
+    libXaw
+    libxcb
+    libXcomposite
+    libXcursor
+    libXdmcp
+    libXext
+    libXi
+    libXinerama
+    libXmu
+    libXrandr
+    libXrender
+    libXv
+    libXxf86vm
+  ];
+  propagatedBuildInputs = [
+    libGL
+    libGLU
+    libglvnd
+  ];
+  #LD_LIBRARY_PATH = "${ld_library_path}";
+
+  postInstall = ''
+    mkdir -p $out/assets
+    cp -r ${assets}/* $out/assets/
+    wrapProgram $out/bin/zemeroth --set ASSET_DIR_NAME $out/assets
+    mkdir -p $out/share/applications
+    substituteAll ${desktopFile}/share/applications/zemeroth.desktop $out/share/applications/zemeroth.desktop
+    mkdir -p $out/lib
+    ln -s /run/opengl-driver/lib/libGLX_mesa.so $out/lib/libGLX.so
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A 2D turn-based tactical game in Rust";
+    homepage = "https://github.com/ozkriff/zemeroth";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ "0x4A6F" ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d71a039199cb..f03df8dada95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23341,6 +23341,8 @@ in
 
   zdoom = callPackage ../games/zdoom { };
 
+  zemeroth = callPackage ../games/zemeroth { };
+
   zod = callPackage ../games/zod { };
 
   zoom = callPackage ../games/zoom { };
