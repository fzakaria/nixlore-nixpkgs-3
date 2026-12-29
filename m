From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yara: enable strictDeps
Date: Tue, 29 Dec 2026 13:38:36 +0000
Message-ID: <608931.patch.6cc163d6c972@nixpkgs.nixlore.dev>
In-Reply-To: <608931@nixpkgs.nixlore.dev>
References: <608931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608931/commits/6cc163d6c9728d23425a0517598c58ea0755401e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index 1e0707078514..b7cbfdfd624d 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableMagic [ file ]
   ++ lib.optionals enableCuckoo [ jansson ];
 
+  strictDeps = true;
+
   preConfigure = "./bootstrap.sh";
 
   configureFlags = [
