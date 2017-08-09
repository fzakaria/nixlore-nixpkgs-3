From: "Phil" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tor: fix default/example mixup
Date: Wed, 09 Aug 2017 17:19:22 +0000
Message-ID: <28081.patch.27c6ac2ffe36@nixpkgs.nixlore.dev>
In-Reply-To: <28081@nixpkgs.nixlore.dev>
References: <28081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28081/commits/27c6ac2ffe369bd687a8ceeeec6cc340ead71629
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 929c13905230..a246885a5226 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -378,7 +378,8 @@ in
             };
           };
         }));
-        default = {
+        default = {};
+        example = {
           "/path/to/hidden/service/dir/" = {
             hiddenServicePorts = [ { virtualPort = 80; } ];
           };
