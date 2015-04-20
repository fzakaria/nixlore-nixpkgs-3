From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix bug in xrandrMonitorSections (head vs last)
Date: Mon, 20 Apr 2015 20:59:19 +0000
Message-ID: <7491.patch.0b59ff661668@nixpkgs.nixlore.dev>
In-Reply-To: <7491@nixpkgs.nixlore.dev>
References: <7491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7491/commits/0b59ff6616689466c2700831e17c57679d5be668
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 64e0d4d8050e..69194b4e2a7b 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -56,7 +56,7 @@ let
         Section "Monitor"
           Identifier "${current.name}"
           ${optionalString (previous != []) ''
-          Option "RightOf" "${(head previous).name}"
+          Option "RightOf" "${(last previous).name}"
           ''}
         EndSection
       '';
