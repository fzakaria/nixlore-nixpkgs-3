From: "Brian Hicks" <brian@brianthicks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] postgresql-typed: disable test suite
Date: Sat, 25 Jan 2020 13:38:55 +0000
Message-ID: <78466.patch.f83a22f83dc9@nixpkgs.nixlore.dev>
In-Reply-To: <78466@nixpkgs.nixlore.dev>
References: <78466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78466/commits/f83a22f83dc9389d21b2e99474e511aaf9eedfe4
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test suite requires a running PostgreSQL instance to complete
successfully, so we'll just skip that.
---
 .../haskell-modules/configuration-hackage2nix.yaml            | 1 -
 pkgs/development/haskell-modules/configuration-nix.nix        | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e6c8bce8bbd5..e95bb436814d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8067,7 +8067,6 @@ broken-packages:
   - postgresql-simple-queue
   - postgresql-simple-sop
   - postgresql-simple-typed
-  - postgresql-typed
   - postgresql-typed-lifted
   - postgrest
   - postgrest-ws
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9eedb0fed855..9a293de7712a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -695,4 +695,8 @@ self: super: builtins.intersectAttrs super {
       spagoWithoutChecks = dontCheck spagoFixHpack;
     in
     spagoWithoutChecks;
+
+  # checks SQL statements at compile time, and so requires a running PostgreSQL
+  # database to run it's test suite
+  postgresql-typed = dontCheck super.postgresql-typed;
 }
