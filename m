From: "mox-mox" <mox-mox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding passthru to ion shell to allow using it as a login shell as advised for a similar case in https://github.com/NixOS/nixpkgs/issues/45830
Date: Tue, 31 Dec 2019 05:41:43 +0000
Message-ID: <76729.patch.89c23241ed25@nixpkgs.nixlore.dev>
In-Reply-To: <76729@nixpkgs.nixlore.dev>
References: <76729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76729/commits/89c23241ed255fc7e47f7249f82cbba66703465e
X-GitHub-Login: mox-mox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/ion/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/ion/default.nix b/pkgs/shells/ion/default.nix
index 2bd376593879..2010f34ef7e6 100644
--- a/pkgs/shells/ion/default.nix
+++ b/pkgs/shells/ion/default.nix
@@ -23,4 +23,8 @@ buildRustPackage rec {
     platforms = platforms.all;
     broken = stdenv.isDarwin;
   };
+
+  passthru = {
+	  shellPath = "/bin/ion";
+  };
 }
