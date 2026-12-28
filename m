From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libcaca: enable strictDeps
Date: Mon, 28 Dec 2026 22:51:09 +0000
Message-ID: <608701.patch.7152e37a08b7@nixpkgs.nixlore.dev>
In-Reply-To: <608701@nixpkgs.nixlore.dev>
References: <608701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608701/commits/7152e37a08b75fd9815f5cd7af4722e35f84fc09
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcaca/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcaca/package.nix b/pkgs/by-name/li/libcaca/package.nix
index d233cdabfe87..aa87eaae3377 100644
--- a/pkgs/by-name/li/libcaca/package.nix
+++ b/pkgs/by-name/li/libcaca/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
   ];
 
+  strictDeps = true;
+
   outputs = [
     "bin"
     "dev"
