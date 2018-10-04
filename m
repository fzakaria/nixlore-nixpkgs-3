From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:28 +0000
Message-ID: <47856.patch.1a1b53a257d7@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/1a1b53a257d71abbd3a0f4731bdc58bf8882c212
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/at/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/at/default.nix b/pkgs/tools/system/at/default.nix
index 1e3bf0c0050c..1d72fea01ca1 100644
--- a/pkgs/tools/system/at/default.nix
+++ b/pkgs/tools/system/at/default.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation rec {
   preConfigure =
     ''
       export SENDMAIL=${sendmailPath}
-      # Purity: force atd.pid to be placed in /var/run regardless of
+      # Purity: force atd.pid to be placed in /run regardless of
       # whether it exists now.
-      substituteInPlace ./configure --replace "test -d /var/run" "true"
+      substituteInPlace ./configure --replace "test -d /run" "true"
     '';
 
   configureFlags = [
