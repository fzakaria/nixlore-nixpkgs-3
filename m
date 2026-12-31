From: "Ragr3n" <robin@ragren.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixos/borgmatic: added to tests
Date: Thu, 31 Dec 2026 19:51:29 +0000
Message-ID: <609932.patch.983740396ede@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/983740396edeecf00d0366e855651fe4faee583b
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new repository to test that includes encryption and omits the label.
---
 nixos/tests/borgmatic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/borgmatic.nix b/nixos/tests/borgmatic.nix
index e89e2b05e4ef..4404930915f8 100644
--- a/nixos/tests/borgmatic.nix
+++ b/nixos/tests/borgmatic.nix
@@ -13,6 +13,10 @@
               label = "local";
               path = "/var/backup";
             }
+            {
+              path = "/var/backup2";
+              encryption = "repokey-blake2";
+            }
           ];
           keep_daily = 7;
         };
