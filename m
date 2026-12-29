From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: set version tag
Date: Tue, 29 Dec 2026 19:29:54 +0000
Message-ID: <609075.patch.4a99a0aae725@nixpkgs.nixlore.dev>
In-Reply-To: <609075@nixpkgs.nixlore.dev>
References: <609075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609075/commits/4a99a0aae72593045414da0e54c558fe02143bd6
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1n1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 0b40d2f06338..0a782ee61be1 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
   version = "2.0.1";
 
+  env.M1N1_VERSION_TAG = "v${finalAttrs.version}";
+
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "m1n1";
