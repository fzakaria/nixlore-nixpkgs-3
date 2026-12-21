From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-lib: fix escaping of upstream items
Date: Mon, 21 Dec 2026 01:33:37 +0000
Message-ID: <605302.patch.80d75e25a5d8@nixpkgs.nixlore.dev>
In-Reply-To: <605302@nixpkgs.nixlore.dev>
References: <605302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605302/commits/80d75e25a5d80218285c55ea3da0ff944f5ddac6
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 7e27df3732f9..132543738f2b 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -403,7 +403,7 @@ rec {
         mkdir -p $out
 
         # Copy the upstream systemd units we're interested in.
-        for i in ${toString upstreamUnits}; do
+        for i in ${lib.escapeShellArgs upstreamUnits}; do
           fn=${package}/example/systemd/${typeDir}/$i
           if ! [ -e $fn ]; then echo "missing $fn"; false; fi
           if [ -L $fn ]; then
@@ -420,7 +420,7 @@ rec {
 
         # Copy .wants links, but only those that point to units that
         # we're interested in.
-        for i in ${toString upstreamWants}; do
+        for i in ${lib.escapeShellArgs upstreamWants}; do
           fn=${package}/example/systemd/${typeDir}/$i
           if ! [ -e $fn ]; then echo "missing $fn"; false; fi
           x=$out/$(basename $fn)
