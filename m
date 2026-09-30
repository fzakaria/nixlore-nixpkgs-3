From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] music-assistant: use version numbers from cached package set instead of re-evaluating every package
Date: Wed, 30 Sep 2026 16:36:45 +0000
Message-ID: <568727.patch.8b9305408e9a@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/8b9305408e9a9728859237647faea6724a90f568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163645.GCEo4noxSOE7Tf1S1oj12pF46iIGkG8QK7pAO84CxuU@z>

---
 pkgs/by-name/mu/music-assistant/update-providers.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index 1befe967b5ba..cf7325cde02b 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -196,9 +196,9 @@ def resolve_package_attribute(package: str) -> str:
     return matches.pop()
 
 
-async def get_package_version(package: str) -> str:
-    version = cast(str, await Nix.eval(f"{PACKAGE_SET}.{package}.version"))
-    return version
+def get_package_version(package: str) -> str:
+    package_info = packageset_attributes()[f"{PACKAGE_SET}.{package}"]
+    return cast(str, package_info["version"])
 
 
 @dataclass
@@ -238,7 +238,7 @@ async def resolve_providers(manifests) -> tuple[set, set]:
                 provider.missing.append(requirement.name)
                 continue
 
-            version = await get_package_version(attr)
+            version = get_package_version(attr)
             if version not in requirement.specifier:
                 errors.append(f"{requirement} not satisfied by version {version}")
         if manifest.domain in EXTRA_DEPS:
