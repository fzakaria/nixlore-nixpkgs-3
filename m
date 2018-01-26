From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/predictable-interface-names.nix: add a meaningful drv name
Date: Fri, 26 Jan 2018 20:09:46 +0000
Message-ID: <34305.patch.59659069bcb8@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305/commits/59659069bcb8013209213f29d71e57389cc0c80e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index c117f9da9140..b4c2039923cf 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -5,7 +5,7 @@ with import ../lib/testing.nix { inherit system; };
 let boolToString = x: if x then "yes" else "no"; in
 let testWhenSetTo = predictable: withNetworkd:
 makeTest {
-  name = "predictableInterfaceNames-${boolToString predictable}-with-networkd-${boolToString withNetworkd}";
+  name = "${if predictable then "" else "un"}predictableInterfaceNames${if withNetworkd then "-with-networkd" else ""}";
   meta = {};
 
   machine = { config, pkgs, ... }: {
