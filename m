From: "Darius Jahandarie" <djahandarie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/supplicant: Don't *stop* supplicant on machine resume. Fixes #51582
Date: Fri, 20 Mar 2020 15:20:28 +0000
Message-ID: <83000.patch.5fa345922f1d@nixpkgs.nixlore.dev>
In-Reply-To: <83000@nixpkgs.nixlore.dev>
References: <83000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83000/commits/5fa345922f1d5534be1c9ba9162c0bab3354e157
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/supplicant.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index 35c1e649e2e1..b5b9989ce186 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -39,8 +39,6 @@ let
         bindsTo = deps;
         after = deps;
         before = [ "network.target" ];
-        # Receive restart event after resume
-        partOf = [ "post-resume.target" ];
 
         path = [ pkgs.coreutils ];
 
