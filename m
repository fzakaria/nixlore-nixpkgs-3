From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsecret: enable strictDeps
Date: Wed, 16 Dec 2026 19:59:33 +0000
Message-ID: <603385.patch.2f47cceec00d@nixpkgs.nixlore.dev>
In-Reply-To: <603385@nixpkgs.nixlore.dev>
References: <603385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603385/commits/2f47cceec00d67fa452aaaf67cccd76ed3489798
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsecret/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index c21d84bebbc2..7f0ece534315 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -123,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     gjs
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "gtk_doc" withIntrospection)
