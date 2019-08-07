From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wireguard: if the table is created wrong, this teardown fails and then startup fails again.
Date: Wed, 07 Aug 2019 22:21:04 +0000
Message-ID: <66300.patch.9c70692ce04b@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300/commits/9c70692ce04b281a9d8c7cdad4937dacfd2bc558
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 2a1f9d986030..a1e2ef16eb61 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -342,8 +342,8 @@ let
 
         postStop = ''
           ${optionalString (values.fwmark != null) ''
-            ip rule delete not fwmark "${toString values.fwmark}" table "${toString values.table}"
-            ip rule delete table "${values.table}" suppress_prefixlength 0
+            ip rule delete not fwmark "${toString values.fwmark}" table "${toString values.table}" || true
+            ip rule delete table "${values.table}" suppress_prefixlength 0 || true
           ''}
           ip link del dev ${name}
           ${values.postShutdown}
