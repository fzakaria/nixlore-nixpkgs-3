From: "aciddemon" <15729021+AcidDemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: make source hash reproducible
Date: Thu, 17 Dec 2026 16:27:14 +0000
Message-ID: <603828.patch.0032dd330fdf@nixpkgs.nixlore.dev>
In-Reply-To: <603828@nixpkgs.nixlore.dev>
References: <603828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603828/commits/0032dd330fdfaf37ac85cbfaaa5f1a9a1149b1c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b28593b8c30f103b52ad74bd89443dfaa28497e)
---
 pkgs/by-name/wi/wireshark/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index 70a2022c5757..ccca5a774421 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -71,7 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wireshark";
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+fC9LSCBuQsA6c3rXfOXvm7ICU3u1K7hgupPWJgjD0E=";
+    hash = "sha256-Vgv2U6YSXylF5lu6i5BHN5uY24ZQcGX0DZbv3G5UXoA=";
+    # GitLab expands export-subst refs, which change over time
+    # https://github.com/NixOS/nixpkgs/issues/84312
+    postFetch = ''
+      sed -i "/^GIT_EXPORT_SUBST_D = /s/'.*'/'tag: v${finalAttrs.version}'/" "$out/tools/make-version.py"
+    '';
   };
 
   patches = [
