From: "Mathias Schreck" <mathias.schreck@joyn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: fix incorrect dependency version of tomlkit
Date: Thu, 05 Mar 2020 14:42:37 +0000
Message-ID: <81826.patch.8eff72145d7d@nixpkgs.nixlore.dev>
In-Reply-To: <81826@nixpkgs.nixlore.dev>
References: <81826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81826/commits/8eff72145d7d171a2bfb6bc6e1e25492022a6278
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 38fd32f38b65..33f7c6a38eaa 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -21,6 +21,14 @@ let
           sha256 = "0glsvaz8igi2wy1hsnhm9fkn6560vdvdixzvkq6dn20z3hpaa5hk";
         };
       });
+
+      tomlkit = super.tomlkit.overridePythonAttrs (oldAttrs: rec {
+        version = "0.5.8";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "0sf2a4q61kf344hjbw8kb6za1hlccl89j9lzqw0l2zpddp0hrh9j";
+        };
+      });
     };
   };
 
