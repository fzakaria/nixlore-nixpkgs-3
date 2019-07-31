From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupatch: CVE-2019-13636
Date: Wed, 31 Jul 2019 14:20:27 +0000
Message-ID: <65660.patch.562a5a5a15c0@nixpkgs.nixlore.dev>
In-Reply-To: <65660@nixpkgs.nixlore.dev>
References: <65660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65660/commits/562a5a5a15c05d570cf19f479f69782cd7570cff
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnupatch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
index 1a5cda5799dc..3ea930db2555 100644
--- a/pkgs/tools/text/gnupatch/default.nix
+++ b/pkgs/tools/text/gnupatch/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
     })
     # https://git.savannah.gnu.org/cgit/patch.git/commit/?id=9c986353e420ead6e706262bf204d6e03322c300
     ./CVE-2018-6952.patch
+    (fetchurl {
+      url = "https://git.savannah.gnu.org/cgit/patch.git/patch/?id=dce4683cbbe107a95f1f0d45fabc304acfb5d71a";
+      name = "CVE-2019-13636.patch";
+      sha256 = "10mmp6g83w4hx4rkay14fnyaqnirszp0smk913sskgza953d7mp4";
+    })
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
