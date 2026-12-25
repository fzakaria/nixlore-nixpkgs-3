From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtkclient: add pyprojectVersionPatchHook
Date: Fri, 25 Dec 2026 23:26:18 +0000
Message-ID: <607437.patch.968989911e8d@nixpkgs.nixlore.dev>
In-Reply-To: <607437@nixpkgs.nixlore.dev>
References: <607437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607437/commits/968989911e8de470ac38570553c6c1a7fcca9228
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtkclient/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
index 6f272686c00f..5d7ce07ac391 100644
--- a/pkgs/by-name/mt/mtkclient/package.nix
+++ b/pkgs/by-name/mt/mtkclient/package.nix
@@ -39,6 +39,9 @@ python3Packages.buildPythonApplication rec {
 
     # Dependencies for stage1 kamakiri payloads
     gcc-arm-embedded
+
+    # mtkclient is occasionally sloppy with version numbers
+    python3Packages.pyprojectVersionPatchHook
   ];
 
   pythonImportsCheck = [ "mtkclient" ];
