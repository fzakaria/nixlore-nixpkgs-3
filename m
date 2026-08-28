From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] modelscan: add pyprojectVersionPatchHook
Date: Fri, 28 Aug 2026 20:55:05 +0000
Message-ID: <557507.patch.9e444c487e96@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/9e444c487e96663bf4194e6576c51987fc219eb4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205505.cCBO08vDUtYgXIBe5hsMSHZ8K8aa9KlZWv26O7noDlI@z>

---
 pkgs/by-name/mo/modelscan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/modelscan/package.nix b/pkgs/by-name/mo/modelscan/package.nix
index d6d26b950e93..2affa1748d55 100644
--- a/pkgs/by-name/mo/modelscan/package.nix
+++ b/pkgs/by-name/mo/modelscan/package.nix
@@ -26,6 +26,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     poetry-dynamic-versioning
   ];
 
+  nativeBuildInputs = with python3.pkgs; [ pyprojectVersionPatchHook ];
+
   dependencies = with python3.pkgs; [
     click
     numpy
