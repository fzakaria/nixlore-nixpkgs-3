From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.licenses: mark Fraunhofer FDK licenses as patent-encumbered
Date: Thu, 19 Nov 2026 09:22:32 +0000
Message-ID: <590298.patch.a5d124eec84f@nixpkgs.nixlore.dev>
In-Reply-To: <590298@nixpkgs.nixlore.dev>
References: <590298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590298/commits/a5d124eec84f9a9dde7886f64816a52e5ac43bd4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: claude-opus-5-5

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 2ea18af306d2..bee4bf4778d5 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -660,11 +660,17 @@ lib.mapAttrs mkLicense (
     fraunhofer-fdk = {
       fullName = "Fraunhofer FDK AAC Codec Library";
       spdxId = "FDK-AAC";
+      # "You may use this FDK AAC Codec software or modifications thereto only for
+      # purposes that are authorized by appropriate patent licenses."
+      needsPatentGrant = true;
     };
 
     fraunhofer-fdk-mpeg-h = {
       fullName = "Fraunhofer FDK MPEG-H Software";
       spdxId = "FDK-MPEG-H";
+      # "You may use this Fraunhofer FDK MPEG-H Software or modifications thereto
+      # only for purposes that are authorized by appropriate patent licenses."
+      needsPatentGrant = true;
     };
 
     free = {
