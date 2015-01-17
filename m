From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] hledger-web: test suite has been fixed
Date: Sat, 17 Jan 2015 11:00:54 +0000
Message-ID: <5812.patch.2225b43bd497@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/2225b43bd497fa647d8aef7969f1cd4460e87620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1b54e8690332..d99695ccc870 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -54,9 +54,6 @@ self: super: {
   # 0.7.0.2 doesn't accept recent versions of HaXml.
   encoding = doJailbreak super.encoding;
 
-  # https://github.com/simonmichael/hledger/issues/232
-  hledger-web = dontCheck super.hledger-web;
-
   # Doesn't accept recent versions of vector-space.
   active = doJailbreak super.active;
   diagrams-core = doJailbreak super.diagrams-core; # https://github.com/diagrams/diagrams-core/issues/78
