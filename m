From: "Friedrich Altheide" <friedrich.altheide@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: Fix update script paths
Date: Wed, 16 Dec 2026 12:00:33 +0000
Message-ID: <603167.patch.9739ae0761ed@nixpkgs.nixlore.dev>
In-Reply-To: <603167@nixpkgs.nixlore.dev>
References: <603167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603167/commits/9739ae0761edeb38d0088a9f0ce331e28a6cfa2b
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributed by: secunet Security Networks AG
On-behalf-of: @secunet-ag <https://github.com/secunet-ag>

Note: The “Co-authored by” information listed below is provided solely for the purpose of identifying the co-authors and has no bearing on copyright or intellectual property rights.
Co-authored-by: Friedrich Altheide <friedrich.altheide@w34you.de>
---
 pkgs/by-name/vi/virtualbox/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/virtualbox/update.sh b/pkgs/by-name/vi/virtualbox/update.sh
index 34d70069c68b..880ab68c7caf 100755
--- a/pkgs/by-name/vi/virtualbox/update.sh
+++ b/pkgs/by-name/vi/virtualbox/update.sh
@@ -28,8 +28,8 @@ if [ ! "$oldVersion" = "$latestVersion" ]; then
 
   virtualboxNixFile=$(nixFile ${attr})
   extpackNixFile=$(nixFile ${attr}Extpack)
-  guestAdditionsIsoNixFile="pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix"
-  virtualboxGuestAdditionsNixFile="pkgs/applications/virtualization/virtualbox/guest-additions/default.nix"
+  guestAdditionsIsoNixFile="pkgs/by-name/vi/virtualbox/guest-additions-iso/default.nix"
+  virtualboxGuestAdditionsNixFile="pkgs/by-name/vi/virtualbox/guest-additions/default.nix"
 
   virtualBoxOldShaSum=$(oldHash ${attr}Extpack)
   extpackOldShaSum=$(oldHash ${attr}Extpack)
