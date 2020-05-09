From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3: expose packageOverrides in passthru
Date: Sat, 09 May 2020 13:33:56 +0000
Message-ID: <87388.patch.a1c0d1dfe421@nixpkgs.nixlore.dev>
In-Reply-To: <87388@nixpkgs.nixlore.dev>
References: <87388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87388/commits/a1c0d1dfe421a2f624cdc64da3760388b3bd2c27
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows (manually) composing packageOverrides, like so:

    python3.override {
      packageOverrides =
        lib.composeExtensions python3.packageOverrides (final: super: { ... });
    }

This is still not great, but without this, you can't use
packageOverrides twice at all, because the second use just clobbers
the first with no way to make sure the first override is applied as
well.
---
 pkgs/development/interpreters/python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 2def54de12d1..94e81f9a00ed 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -38,7 +38,7 @@ with pkgs;
         pkgs = pythonPackages;
         interpreter = "${self}/bin/${executable}";
         inherit executable implementation libPrefix pythonVersion sitePackages;
-        inherit sourceVersion;
+        inherit sourceVersion packageOverrides;
         pythonAtLeast = lib.versionAtLeast pythonVersion;
         pythonOlder = lib.versionOlder pythonVersion;
         inherit hasDistutilsCxxPatch pythonForBuild;
