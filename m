From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Wed, 10 Aug 2016 13:41:26 +0000
Message-ID: <17631.patch.230fed52fdc2@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631/commits/230fed52fdc244b575301ef9f74e877c56cc586d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #15344
---
 default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/default.nix b/default.nix
index 8171f4149d2f..50d4be42237d 100644
--- a/default.nix
+++ b/default.nix
@@ -2,7 +2,23 @@ let requiredVersion = import ./lib/minver.nix; in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
-  abort "This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs"
+# following derivations are updated based on http://hydra.nixos.org/jobset/nix/maintenance/latest-eval
+
+  abort ''
+  This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:
+
+  On x86_64-linux:
+
+    $ nix-env -i /nix/store/mln2lswvkyx6x7j6pcx80cyf06fsc12m-nix-1.11.2
+
+  On i686-linux:
+
+    $ nix-env -i /nix/store/fpa7k4ra0jcy1jq3cig5738dmmqsqyjc-nix-1.11.2
+
+  On x86_64-darwin:
+
+    $ nix-env -i /nix/store/mcfhmajqw93xs4bgk55822gag11qs7yk-nix-1.11.2
+  ''
 
 else
 
