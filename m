From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-migu: init at 0.2.0
Date: Wed, 23 Dec 2026 20:53:18 +0000
Message-ID: <606633.patch.7306bda039de@nixpkgs.nixlore.dev>
In-Reply-To: <606633@nixpkgs.nixlore.dev>
References: <606633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606633/commits/7306bda039de1c9718c64eba9bf65e48f7605cc8
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-migu/package.nix | 101 +++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/de/desktop-migu/package.nix

diff --git a/pkgs/by-name/de/desktop-migu/package.nix b/pkgs/by-name/de/desktop-migu/package.nix
new file mode 100644
index 000000000000..415f59da4184
--- /dev/null
+++ b/pkgs/by-name/de/desktop-migu/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  nix-update-script,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxkbcommon,
+  libGL,
+  vulkan-loader,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "desktop-migu";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mercen-lee";
+    repo = "desktop-migu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6b6YC5XDSyByYPw74G7J4Ns9MzGM8PeTe/24xOLXQRs=";
+  };
+
+  cargoHash = "sha256-O7g2JW+GL4fzbeh5QUwFI8sA2Ts1tMSeTL4o4exMwV8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    alsa-lib
+    libx11
+  ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "migu"
+  ];
+
+  # Aren't able to run under sandbox
+  checkFlags = map (test: "--skip=${test}") [
+    "doodles::tests::impact_breath_and_steam_puffs_have_white_interiors"
+    "doodles::tests::pen_width_in_pixels_survives_scaling_and_rotation"
+    "tests::angry_mouth_closes_to_a_chevron_and_opens_to_a_triangle"
+    "tests::blinking_keeps_both_cheeks_and_the_mouth_still"
+    "tests::both_dizzy_eyes_share_the_same_rotation_on_every_cel"
+    "tests::collar_and_hem_are_plain_white"
+    "tests::comic_toggle_only_changes_the_overlay"
+    "tests::desktop_picking_matches_the_visible_pet_and_leaves_gaps_clear"
+    "tests::drag_and_release_inside_a_single_pose"
+    "tests::hanging_hem_has_one_continuous_lining"
+    "tests::lifted_edge_meets_the_forehead"
+    "tests::rendered_face_and_back"
+    "tests::seated_hem_covers_the_lap_from_both_sides"
+    "tests::seated_skirt_leaves_no_hole_under_the_legs"
+    "tests::skirt_keeps_its_original_widths_and_thin_trim_above_the_boot_cuffs"
+    "tests::squeezed_eyes_face_inward"
+    "update::release::tests::known_sha256_rejects_tampered_bytes"
+  ];
+
+  postInstall = ''
+    install -Dm644 packaging/linux/net.mercen.migu.desktop -t $out/share/applications
+    for size in 256 512; do
+      install -Dm644 assets/icons/icon-$size.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/net.mercen.migu.png
+    done
+  '';
+
+  postFixup = ''
+    patchelf $out/bin/migu --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        libx11
+        libxcursor
+        libxi
+        libxkbcommon
+        libxrandr
+        vulkan-loader
+        wayland
+      ]
+    }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive 3D desktop pet that swings from your cursor";
+    homepage = "https://github.com/mercen-lee/desktop-migu";
+    license = with lib.licenses; [
+      mit
+      ofl
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ DerGrumpf ];
+    mainProgram = "migu";
+    platforms = lib.platforms.linux;
+  };
+})
