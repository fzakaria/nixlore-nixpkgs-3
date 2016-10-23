From: =?utf-8?q?David_P=C3=A4tzel?= <david.a.paetzel+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] enhance python version check
Date: Sun, 23 Oct 2016 14:42:17 +0000
Message-ID: <19801.patch.5a634f2a6fe6@nixpkgs.nixlore.dev>
In-Reply-To: <19801@nixpkgs.nixlore.dev>
References: <19801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19801/commits/5a634f2a6fe6a32b54054a8b84b58be8e4bd7076
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/urlscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
index 2d01d203ba1e..b686c4ba9c44 100644
--- a/pkgs/applications/misc/urlscan/default.nix
+++ b/pkgs/applications/misc/urlscan/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ urwid ];
 
   # FIXME doesn't work with 2.7; others than 2.7 and 3.5 were not tested (yet)
-  disabled = ! isPy35;
+  disabled = !pythonOlder "3.5";
 
   meta = with stdenv.lib; {
     description = "Mutt and terminal url selector (similar to urlview)";
