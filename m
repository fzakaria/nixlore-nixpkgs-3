From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] helium-bin: include bsd3 in meta.license
Date: Sun, 20 Dec 2026 13:54:40 +0000
Message-ID: <605069.patch.3af48c81a856@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/3af48c81a856639a6c8ae893a36de2c93da91fd5
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135440.s6fvu1sdJnE4h63pOtlOwGIhEZfWvPc0SbqJjEOUKoo@z>

---
 pkgs/by-name/he/helium-bin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
index 88bdaff85147..8b5a7b3f49de 100644
--- a/pkgs/by-name/he/helium-bin/package.nix
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -111,7 +111,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Privacy-first browser without distractions";
     homepage = "https://helium.computer/";
-    license = lib.licenses.gpl3Only;
+    license = with lib.licenses; [
+      gpl3Only
+      bsd3
+    ];
     maintainers = with lib.maintainers; [ ippyaku ];
     platforms = [
       "x86_64-linux"
