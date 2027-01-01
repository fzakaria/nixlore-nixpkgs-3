From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] modelscan: add pyprojectVersionPatchHook
Date: Fri, 01 Jan 2027 23:23:31 +0000
Message-ID: <610352.patch.9e444c487e96@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/9e444c487e96663bf4194e6576c51987fc219eb4
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
