From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sabnzbd: fix GHSA-727m-c877-c8gf
Date: Mon, 21 Dec 2026 21:07:35 +0000
Message-ID: <605713.patch.90db7cfd802c@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/90db7cfd802c3ea04951aa6bac4ca9df674546f7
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
index f4e90a971f47..c9612122c01b 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -112,6 +112,12 @@ stdenv.mkDerivation rec {
       excludes = [ "tests/test_nzbobject.py" ];
       hash = "sha256-oQc9iYhP4B8OboXYUoqkFJrv+oW2s+VhfJ7A7Ja94FU=";
     })
+    (fetchpatch {
+      name = "GHSA-727m-c877-c8gf.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/c90ab4ee593220d58b9e849269fac846517b13bc.patch";
+      excludes = [ "tests/test_postproc.py" ];
+      hash = "sha256-jWA80CfC+4svV+2BxdI6sRBGm02PaWfaBXasTR8GZwY=";
+    })
   ];
 
   nativeBuildInputs = [ makeWrapper ];
