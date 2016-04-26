From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers: test imperative and ipv4 in small-release
Date: Tue, 26 Apr 2016 19:31:19 +0000
Message-ID: <15015.patch.2682a5c178db@nixpkgs.nixlore.dev>
In-Reply-To: <15015@nixpkgs.nixlore.dev>
References: <15015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15015/commits/2682a5c178db81288eb4bcaada815942d768159a
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test imperative containers and declarative containers with ipv4. These two
tests are basically the extraction of the containers test from before.
---
 nixos/release-small.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 08ca4cfb3e40..fb5a97f98ab9 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -31,7 +31,8 @@ in rec {
     inherit (nixos') channel manual iso_minimal dummy;
     tests = {
       inherit (nixos'.tests)
-        containers
+        containers-imperative
+        containers-ipv4
         firewall
         ipv6
         login
