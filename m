From: "Ragr3n" <robin@ragren.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/45] nixos/borgmatic: added to tests
Date: Sat, 08 Aug 2026 19:58:39 +0000
Message-ID: <550583.patch.1ee524aca6a7@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/1ee524aca6a7c770532581f846a076cec5c6d612
X-GitHub-Login: ninelore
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
