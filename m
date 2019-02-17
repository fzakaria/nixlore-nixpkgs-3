From: "John Grosen" <jmgrosen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos: modules: spotifyd: add description to config
Date: Sun, 17 Feb 2019 00:30:22 +0000
Message-ID: <55923.patch.4fe3ba7363d4@nixpkgs.nixlore.dev>
In-Reply-To: <55923@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923/commits/4fe3ba7363d46bbac435144cc732538942c31023
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 7fc7e86bd711..139a9cac13e6 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -21,6 +21,10 @@ in
       config = mkOption {
         default = "";
         type = types.lines;
+        description = ''
+          Configuration for Spotifyd. For syntax and directives, see
+          https://github.com/Spotifyd/spotifyd#Configuration.
+        '';
       };
     };
   };
