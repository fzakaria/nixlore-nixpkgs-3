From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Tor module: append redundant specifications of 'extraConfig', via 'types.lines'.
Date: Thu, 11 Dec 2014 14:49:28 +0000
Message-ID: <5297.patch.c005dc0e6bda@nixpkgs.nixlore.dev>
In-Reply-To: <5297@nixpkgs.nixlore.dev>
References: <5297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5297/commits/c005dc0e6bdaf97e3fb8ec8b687c29b53b2ceab1
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 87223a6bdd8b..2b4132cb5688 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -58,7 +58,7 @@ in
       };
 
       extraConfig = mkOption {
-        type = types.str;
+        type = types.lines;
         default = "";
         description = ''
           Extra configuration. Contents will be added verbatim to the
