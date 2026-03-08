From: "Ragr3n" <robin@ragren.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgmatic: added to tests Added new repository to test that includes encryption and omits the label.
Date: Sun, 08 Mar 2026 21:17:06 +0000
Message-ID: <498026.patch.bc033db60edf@nixpkgs.nixlore.dev>
In-Reply-To: <498026@nixpkgs.nixlore.dev>
References: <498026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498026/commits/bc033db60edfa55af9afdb920aff81ba63544e3c
X-GitHub-Login: Ragr3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
