From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix installation of figlet 2.2.4.
Date: Mon, 04 Jun 2012 17:59:21 +0000
Message-ID: <2.patch.c29c7a75bf7a@nixpkgs.nixlore.dev>
In-Reply-To: <2@nixpkgs.nixlore.dev>
References: <2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2/commits/c29c7a75bf7a3aca6e04e3be234eb4406bc0f618
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/figlet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/figlet/default.nix b/pkgs/tools/misc/figlet/default.nix
index 100cfda0d39f..488f8020b639 100644
--- a/pkgs/tools/misc/figlet/default.nix
+++ b/pkgs/tools/misc/figlet/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation {
     sha256 = "19qcmm9cmf78w1z7gbpyj9wmrfjzjl25sax9f2j37sijznrh263f";
   };
 
+  installPhase = "make prefix=$out install";
+
   preConfigure = ''
     mkdir -p $out/{man/man6,bin}
     makeFlags="DESTDIR=$out/bin MANDIR=$out/man/man6 DEFAULTFONTDIR=$out/share/figlet"
