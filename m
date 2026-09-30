From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] music-assistant: dedupe and sort dependency information
Date: Wed, 30 Sep 2026 16:36:47 +0000
Message-ID: <568727.patch.0d196c119b44@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/0d196c119b44d99542f6df2b794a02396d06db91
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/update-providers.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index cf7325cde02b..193cf31de7c1 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -250,7 +250,7 @@ async def resolve_providers(manifests) -> tuple[set, set]:
         providers.add(provider)
     if errors:
         print("\n - ", end="")
-        print("\n - ".join(errors))
+        print("\n - ".join(sorted(set(errors))))
 
     builtins = {manifest.domain for manifest in manifests if manifest.builtin}
 
