From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwgen-secure: fix build
Date: Sun, 27 Dec 2026 04:03:59 +0000
Message-ID: <607899.patch.3698c64f228d@nixpkgs.nixlore.dev>
In-Reply-To: <607899@nixpkgs.nixlore.dev>
References: <607899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607899/commits/3698c64f228d4e962e5268ec07ad20b8dd012c79
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pw/pwgen-secure/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pw/pwgen-secure/package.nix b/pkgs/by-name/pw/pwgen-secure/package.nix
index 89a8e73473e2..adf033b0764c 100644
--- a/pkgs/by-name/pw/pwgen-secure/package.nix
+++ b/pkgs/by-name/pw/pwgen-secure/package.nix
@@ -32,6 +32,9 @@ buildPythonApplication rec {
 
     substituteInPlace pwgen_secure/rpg.py \
       --replace-fail "os.path.join(path, 'words.txt')" "os.path.join('$shareDir', 'words.txt')"
+
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.9.0"' 'version="${version}"'
   '';
 
   build-system = with python3Packages; [ setuptools ];
