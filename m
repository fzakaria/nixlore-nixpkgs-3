From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/bootvine: hold stage 2 with a shell loop
Date: Fri, 11 Dec 2026 19:36:16 +0000
Message-ID: <600978.patch.79009a022808@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/79009a022808987a64e9f827298b91d8cf267a80
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hold-stage2 ran util-linux's script, which is not on the search path of
stage 2 units, so it failed at once and held nothing. The stage 2
subtest only passed while bootvine still showed the failed unit.
---
 nixos/tests/bootvine.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
index 4720546d0381..1834685d869b 100644
--- a/nixos/tests/bootvine.nix
+++ b/nixos/tests/bootvine.nix
@@ -23,10 +23,8 @@
     systemd.services = {
       hold-stage2 = {
         wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Type = "oneshot";
-          ExecStart = "script 'until [ -e /run/release-stage2 ]; do sleep 0.1; done'";
-        };
+        serviceConfig.Type = "oneshot";
+        script = "until [ -e /run/release-stage2 ]; do sleep 0.1; done";
       };
       # test script needs its shell while stage 2 is held
       backdoor.before = [ "hold-stage2.service" ];
