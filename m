From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: Add documentation
Date: Mon, 28 Dec 2026 20:39:12 +0000
Message-ID: <608651.patch.1f226a793133@nixpkgs.nixlore.dev>
In-Reply-To: <608651@nixpkgs.nixlore.dev>
References: <608651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608651/commits/1f226a7931332a87272221cd44332c75a4301192
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following #491792 , there is another mecanism to provide credentials to
be able to download the `factorio` binary.
This commits adds these new instructions to the help message guiding
`factorio` users.
---
 pkgs/by-name/fa/factorio/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 2691793f5853..f6b15ad84a8c 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -66,6 +66,20 @@ let
         };
       }
 
+      Alternatively, instead of getting the credentials written to the store,
+      you can inject them into the `nix` daemon as environment variables loaded
+      from a file:
+
+        # /path/to/env/file
+        NIX_FACTORIO_USERNAME=my_factorio_username
+        NIX_FACTORIO_TOKEN=my_factorio_token
+
+        # configuration.nix
+        systemd.services = {
+          nix-daemon.serviceConfig.EnvironmentFile = "/path/to/env/file";
+          "nix-daemon@".serviceConfig.EnvironmentFile = "/path/to/env/file";
+        };
+
       Alternatively, instead of providing the username+token, you may manually
       download the release through https://factorio.com/download , then add it to
       the store using e.g.:
