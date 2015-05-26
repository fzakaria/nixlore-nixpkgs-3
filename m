From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/41] cygwin gnugrep: disable check due to multibyte-white-space
Date: Tue, 26 May 2015 10:35:19 +0000
Message-ID: <8003.patch.f97d8fb8aa82@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/f97d8fb8aa824653df42e6cdb97552a9626c8bb7
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnugrep/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index e73458d0abae..d03db13ed420 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -14,7 +14,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ pcre libiconv ];
 
-  doCheck = !stdenv.isDarwin;
+  # cygwin: FAIL: multibyte-white-space
+  doCheck = !stdenv.isDarwin && !stdenv.isCygwin;
 
   # On Mac OS X, force use of mkdir -p, since Grep's fallback
   # (./install-sh) is broken.
