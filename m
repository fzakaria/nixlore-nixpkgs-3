From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] zammad: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:47 +0000
Message-ID: <527421.patch.0058e1ee2525@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/0058e1ee2525392d1c43e940a2c601e8601009f9
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060347.kTctoy6gOjdndZ5Z6404YwmETI6fflAjojOkBCxw2Uw@z>

---
 pkgs/by-name/za/zammad/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 9cc3ca48a241..af090726064a 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -8,7 +8,7 @@
   bundlerEnv,
   callPackage,
   procps,
-  ruby,
+  ruby_3_4,
   postgresql,
   jq,
   moreutils,
@@ -25,6 +25,7 @@
 let
   pname = "zammad";
   version = "7.3.1";
+  ruby = ruby_3_4;
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
