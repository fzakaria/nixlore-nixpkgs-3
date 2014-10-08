From: "Florent Becker" <florent.becker@univ-orleans.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Force rebuild of monotone-viz
Date: Wed, 08 Oct 2014 13:52:35 +0000
Message-ID: <4424.patch.b572766c8b3a@nixpkgs.nixlore.dev>
In-Reply-To: <4424@nixpkgs.nixlore.dev>
References: <4424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4424/commits/b572766c8b3a9bf4096c829bbdb54c8ffb6f5986
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/monotone-viz/mtn-head.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/monotone-viz/mtn-head.nix b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
index 8135c62b715b..67ee7baaa279 100644
--- a/pkgs/applications/version-management/monotone-viz/mtn-head.nix
+++ b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
@@ -21,6 +21,8 @@ rec {
     autoconf -I .
   '') ["minInit" "addInputs" "doUnpack"];
 
+  dobedowah = "true";
+
   name = "monotone-viz-mtn-head";
   meta = {
     description = "Monotone commit tree visualizer";
