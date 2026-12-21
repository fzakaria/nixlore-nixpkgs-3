From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sabnzbd: fix GHSA-73q2-vw82-jr46
Date: Mon, 21 Dec 2026 21:07:32 +0000
Message-ID: <605713.patch.d8fd4f907c49@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/d8fd4f907c4940dbf1d2965777db7628d8b2aeb0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: sabnzbd 5.2.0 cannot be backported.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index c7e2f6d01caf..ee8df1844c55 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -94,6 +94,12 @@ stdenv.mkDerivation rec {
       hash = "sha256-y/bnfI0qibhaK3We44QRIf0HEA78Ko2s+BwHud3mB+A=";
     })
     ./GHSA-rpwc-qfxm-7h2v-script-log.patch
+    (fetchpatch {
+      name = "GHSA-73q2-vw82-jr46.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/f5552c94393c9ff10be2730ec5a66d61b9a1352a.patch";
+      excludes = [ "tests/test_nzbobject.py" ];
+      hash = "sha256-WJGmviB87tO+z+H8zy1BbncP+/pfJ3POE5UFmIDUet0=";
+    })
   ];
 
   nativeBuildInputs = [ makeWrapper ];
