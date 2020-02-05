From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.systems.elaborate: isArm -> isAarch32
Date: Wed, 05 Feb 2020 19:00:43 +0000
Message-ID: <79291.patch.a7835b936ed8@nixpkgs.nixlore.dev>
In-Reply-To: <79291@nixpkgs.nixlore.dev>
References: <79291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79291/commits/a7835b936ed8836475ca1aab01e921c3b256776d
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the last reference to isArm.  isArm is deprecated after 18.03.
This substitution was performed tree-wide in #37401.
---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 026117cc34fd..36afdae38668 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -84,7 +84,7 @@ rec {
         else final.parsed.cpu.name;
 
       qemuArch =
-        if final.isArm then "arm"
+        if final.isAarch32 then "arm"
         else if final.isx86_64 then "x86_64"
         else if final.isx86 then "i386"
         else {
