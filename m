From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] seadrive-gui: add documentation
Date: Mon, 12 Aug 2019 20:14:38 +0000
Message-ID: <66540.patch.e2813022c16c@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/e2813022c16c3cffc30c82fa2f058b8811c7b074
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-gui/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index a015c6dc79fc..6d340b56dee6 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -42,8 +42,13 @@ stdenv.mkDerivation rec {
     qtwebengine
   ];
 
+  # seadrive-gui defaults to Debug build type
+  # https://github.com/haiwen/seadrive-gui/blob/v1.0.7/CMakeLists.txt#L13
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
+  # seadrive-gui calls seadrive-daemon/bin/seadrive at runtime
+  # seadrive-daemon implements the actual file syncing,
+  # while seadrive-gui is a gui to call and monitor seadrive-daemon
   postInstall = ''
     makeWrapper ${seadrive-daemon}/bin/seadrive $out/bin/seadrive
   '';
