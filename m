From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/etc: revert sanitizing sources, they are already sanitised.
Date: Wed, 30 May 2018 19:07:00 +0000
Message-ID: <41276.patch.739f48572620@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276/commits/739f48572620246c287129e69a3fefd2a234fe66
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc.nix     | 2 +-
 nixos/modules/system/etc/make-etc.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index ba330a5b06c4..90987be96d3a 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -17,7 +17,7 @@ let
     allowSubstitutes = false;
 
     /* !!! Use toXML. */
-    sources = map (x: escapeShellArg x.source) etc';
+    sources = map (x: x.source) etc';
     targets = map (x: escapeShellArg x.target) etc';
     modes = map (x: escapeShellArg x.mode) etc';
     users  = map (x: escapeShellArg x.user) etc';
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index f1c68685364d..8930e082dcf5 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -3,7 +3,7 @@ source $stdenv/setup
 mkdir -p $out/etc
 
 set -f
-eval "sources_=($sources)"
+sources_=($sources)
 eval "targets_=($targets)"
 eval "modes_=($modes)"
 eval "users_=($users)"
