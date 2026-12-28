From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-cloud-cpp: enable structuredAttrs
Date: Mon, 28 Dec 2026 14:41:27 +0000
Message-ID: <608519.patch.4e86317fefad@nixpkgs.nixlore.dev>
In-Reply-To: <608519@nixpkgs.nixlore.dev>
References: <608519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608519/commits/4e86317fefad7944861b291fca62766006bb118a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index 534fcb4734a3..e2b6c5c6bd14 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -162,6 +162,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   requiredSystemFeatures = [ "big-parallel" ];
 
+  __structuredAttrs = true;
+
   meta = {
     license = lib.licenses.asl20;
     homepage = "https://github.com/googleapis/google-cloud-cpp";
