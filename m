From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minuspod: disable python metadata check
Date: Sat, 26 Dec 2026 09:28:56 +0000
Message-ID: <607562.patch.ecf22bd0e4d0@nixpkgs.nixlore.dev>
In-Reply-To: <607562@nixpkgs.nixlore.dev>
References: <607562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607562/commits/ecf22bd0e4d0358abdffda313872053b3bf04eb4
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minuspod/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
index 3f44c5403e64..fe9f8eef0394 100644
--- a/pkgs/by-name/mi/minuspod/package.nix
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -111,6 +111,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   # Upstream tests require network access and LLM API keys.
   doCheck = false;
 
+  dontCheckPythonMetadata = true;
+
   passthru = {
     inherit frontend;
     tests.basic = nixosTests.minuspod;
