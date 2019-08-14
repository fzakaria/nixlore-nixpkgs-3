From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: set HOME
Date: Wed, 14 Aug 2019 12:02:04 +0000
Message-ID: <66616.patch.3bb119b2edc6@nixpkgs.nixlore.dev>
In-Reply-To: <66616@nixpkgs.nixlore.dev>
References: <66616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66616/commits/3bb119b2edc60f7c816fd512bdabffd6413918fe
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 6afe93c7e4c1..1fef3a767a0c 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -79,6 +79,10 @@ in stdenv.mkDerivation (args // {
 
   configurePhase = args.configurePhase or ''
     runHook preConfigure
+
+    # https://github.com/NixOS/nixpkgs/issues/61618
+    export HOME=$(mktemp -d)
+
     mkdir -p .cargo
     cat >> .cargo/config <<'EOF'
     [target."${stdenv.buildPlatform.config}"]
