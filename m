From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujoco: fix linking with libsimulate.a
Date: Sun, 27 Dec 2026 11:14:56 +0000
Message-ID: <608006.patch.7168533ed860@nixpkgs.nixlore.dev>
In-Reply-To: <608006@nixpkgs.nixlore.dev>
References: <608006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608006/commits/7168533ed8604a3f043e47edfa973a388061b50b
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsimulate.a cannot be linked to programs due to the use of LTO. The
index of the library contains no real symbols, which can be seen by
running:

    $ nm $(nix-build -A mujoco --no-out-link)/lib/libsimulate.a

    simulate.cc.o:
    nm: simulate.cc.o: plugin needed to handle lto object
    0000000000000001 C __gnu_lto_slim

Linking a simple program like the following fails:

cat > main.cc <<'EOF'
int main() { mujoco::GlfwAdapter adapter; }
EOF

nix-shell -p mujoco glfw --run 'g++ -std=c++20 main.cc -lsimulate -lmujoco -lglfw -o repro'

With this change, index of libsimulate.a contains normal symbols and
can be linked to applications.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/mu/mujoco/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index b63d0ee7468a..d48ba8437297 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -145,6 +145,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MUJOCO_SAMPLES_USE_SYSTEM_GLFW" true)
   ];
 
+  # MuJoCo enables LTO. The strip hook re-indexes static libraries with a
+  # ranlib that doesn't understand slim LTO objects, which makes
+  # libsimulate.a unusable. Fat objects also contain regular symbols.
+  env.NIX_CFLAGS_COMPILE = "-ffat-lto-objects";
+
   # Move things into place so that cmake doesn't try downloading dependencies.
   preConfigure = ''
     mkdir -p build/_deps
