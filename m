From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] Enable static data for sensu server test.
Date: Tue, 26 Apr 2016 09:01:09 +0000
Message-ID: <14995.patch.b020e94434b5@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/b020e94434b5ac4c526934a1b1e534dc2a6182a7
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that this broke now.
---
 nixos/modules/flyingcircus/tests/sensu.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/flyingcircus/tests/sensu.nix b/nixos/modules/flyingcircus/tests/sensu.nix
index 90805b88be72..49b06af562ff 100644
--- a/nixos/modules/flyingcircus/tests/sensu.nix
+++ b/nixos/modules/flyingcircus/tests/sensu.nix
@@ -12,6 +12,7 @@ import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
 
       {
         imports = [ ../manage/default.nix
+                    ../static/default.nix
                     ../services/default.nix
                     ../packages/default.nix
                     ../platform/default.nix ];
