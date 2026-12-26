From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pq-cli: fix build by disabling the Python metadata check
Date: Sat, 26 Dec 2026 02:48:43 +0000
Message-ID: <607478.patch.fe7eb5b55ae8@nixpkgs.nixlore.dev>
In-Reply-To: <607478@nixpkgs.nixlore.dev>
References: <607478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607478/commits/fe7eb5b55ae82bfaf94160c257fe99227b500a20
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226024843.uMlqPf1VxgtG-z3ct_9kxeMApkAXf9xfheChd-fxt8w@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/pq/pq-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index 846e240d6578..29790511449b 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -32,6 +32,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
+  # Python project is called pqcli
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
