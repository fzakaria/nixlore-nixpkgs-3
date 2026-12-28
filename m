From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waytrogen: fix shell completion paths
Date: Mon, 28 Dec 2026 10:32:21 +0000
Message-ID: <608410.patch.4317e83ff3bf@nixpkgs.nixlore.dev>
In-Reply-To: <608410@nixpkgs.nixlore.dev>
References: <608410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608410/commits/4317e83ff3bfb0faa1a8ee47654787744b903665
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228103221.lqHAhxSu7z4vfUkwP7GTI6Mj_XhDkkKdPMmpJEJJwK8@z>

---
 pkgs/by-name/wa/waytrogen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
index 396d0742735d..8b5b59f3af49 100644
--- a/pkgs/by-name/wa/waytrogen/package.nix
+++ b/pkgs/by-name/wa/waytrogen/package.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     hash = "sha256-5XgajiMJpiy7OzsrrsKwxC4dstvSj5JDU3Iw0zOnfMM=";
   };
+  postPatch = ''
+  substituteInPlace src/meson.build \
+  --replace-fail "'target' / 'completions'" "'target' / 'release' / 'completions'"
+  '';
 
   nativeBuildInputs = [
     pkg-config
