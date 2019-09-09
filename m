From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/buildkite-agents: prefix buildkite- to usernames
Date: Mon, 09 Sep 2019 20:31:32 +0000
Message-ID: <68378.patch.729a9684366a@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/729a9684366a836b10cb6928605e9affc9a4d0c1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be weird for it to e.g. allocate a user named foo just because
one uses foo as the attribute name.
---
 .../services/continuous-integration/buildkite-agents.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 683f04e37a99..21d80395f843 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -46,7 +46,7 @@ let
 
       userName = mkOption {
         readOnly = true;
-        default = name;
+        default = "buildkite-${name}";
         description = ''
           Username of the systemd service this will run as.
         '';
@@ -273,7 +273,7 @@ in {
             # set a long timeout to give buildkite-agent a chance to finish current builds
             TimeoutStopSec = "2 min";
             KillMode = "mixed";
-            StateDirectory = "buildkite-${cfg.userName}";
+            StateDirectory = cfg.userName;
           };
       };
   });
