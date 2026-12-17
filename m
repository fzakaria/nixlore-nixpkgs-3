From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] serf: enable strictDeps
Date: Thu, 17 Dec 2026 18:30:24 +0000
Message-ID: <603879.patch.c403c869aa5a@nixpkgs.nixlore.dev>
In-Reply-To: <603879@nixpkgs.nixlore.dev>
References: <603879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603879/commits/c403c869aa5aef887a73097b9a3880195cbfe8a5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/serf/package.nix b/pkgs/by-name/se/serf/package.nix
index 66fae8ea5aa6..75dd43a1357b 100644
--- a/pkgs/by-name/se/serf/package.nix
+++ b/pkgs/by-name/se/serf/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!stdenv.hostPlatform.isCygwin) libkrb5;
 
+  strictDeps = true;
+
   patches = [
     ./scons.patch
 
