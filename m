From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sabnzbd: restrict NZB metadata copied into job state
Date: Mon, 21 Dec 2026 21:07:34 +0000
Message-ID: <605713.patch.e4feb321b7c8@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/e4feb321b7c8682e6583ba3f212783ea1aab6c21
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent NZB files from setting internal fields such as article
counters. Simplifies the next backport.

Not-cherry-picked-because: sabnzbd 5.2.0 cannot be backported.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index c0e8c64f5e6c..f4e90a971f47 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -106,6 +106,12 @@ stdenv.mkDerivation rec {
       includes = [ "sabnzbd/newsunpack.py" ];
       hash = "sha256-Sj5ducMhN9rW7U/AUv/U3XOnzqvCuxOeldxz3c+S2po=";
     })
+    (fetchpatch {
+      name = "restrict-nzb-metadata.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/495297a8de8b760fdfb114321ebb4de698abd82d.patch";
+      excludes = [ "tests/test_nzbobject.py" ];
+      hash = "sha256-oQc9iYhP4B8OboXYUoqkFJrv+oW2s+VhfJ7A7Ja94FU=";
+    })
   ];
 
   nativeBuildInputs = [ makeWrapper ];
