From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.commoncode: add chardet extra
Date: Thu, 31 Dec 2026 13:29:10 +0000
Message-ID: <609829.patch.48d5b59ef39f@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/48d5b59ef39fda6cb54873493b7eb5c015eb9e94
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/commoncode/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 7683dddc55ef..4d62be936cec 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -40,7 +40,8 @@ buildPythonPackage (finalAttrs: {
     requests
     saneyaml
     text-unidecode
-  ];
+  ]
+  ++ beautifulsoup4.optional-dependencies.chardet;
 
   nativeCheckInputs = [
     pytestCheckHook
