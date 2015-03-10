From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos/tests/chromium: Increase VM memory size.
Date: Tue, 10 Mar 2015 04:56:52 +0000
Message-ID: <6736.patch.5d02f3c1e56c@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/5d02f3c1e56c431f8c7a4944fc203ffd378a75b5
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium is quite memory hungry and we frequently get random crashes in
the tests, so let's set it to 1024 MB because new releases of Chromium
most probably won't consume *less* memory.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(cherry picked from commit eae32fb798400e8189ec0a7301dd22383f748039)
---
 nixos/tests/chromium.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index d571a4358164..efae0ec40459 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -10,6 +10,7 @@ import ./make-test.nix (
   name = "chromium";
 
   machine.imports = [ ./common/x11.nix ];
+  machine.virtualisation.memorySize = 1024;
 
   startupHTML = pkgs.writeText "chromium-startup.html" ''
     <!DOCTYPE html>
