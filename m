From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] procps-ng: Split into multiple outputs
Date: Sat, 27 Oct 2018 17:18:57 +0000
Message-ID: <49294.patch.e936cf842115@nixpkgs.nixlore.dev>
In-Reply-To: <49294@nixpkgs.nixlore.dev>
References: <49294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49294/commits/e936cf8421153e69d512722ba6ce62dfd2c08474
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/procps-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index 272812ccb588..9c6814385337 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
     sha256 = "0r84kwa5fl0sjdashcn4vh7hgfm7ahdcysig3mcjvpmkzi7p9g8h";
   };
 
+  outputs = [ "out" "dev" "man" "doc" ];
+
   buildInputs = [ ncurses ]
     ++ lib.optional withSystemd systemd;
   nativeBuildInputs = [ pkgconfig ];
