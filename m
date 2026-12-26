From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pq-cli: remove unused urwid dependencies
Date: Sat, 26 Dec 2026 02:48:44 +0000
Message-ID: <607478.patch.ddba5b9d87a2@nixpkgs.nixlore.dev>
In-Reply-To: <607478@nixpkgs.nixlore.dev>
References: <607478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607478/commits/ddba5b9d87a28df4aa4a9bd8cb83b68b24a879f9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226024844.g_vBlit31RCaNWfdQE8IcXdRxPjVdLM6SCRVl0c9ufs@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/pq/pq-cli/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index 29790511449b..e11f26c59d41 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -19,13 +19,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ hatchling ];
 
-  dependencies = with python3Packages; [
-    xdg-base-dirs
-    urwid
-    urwid-readline
-  ];
+  dependencies = with python3Packages; [ xdg-base-dirs ];
 
-  pythonRelaxDeps = [
+  # Unused, removed upstream after 1.1.0
+  pythonRemoveDeps = [
     "urwid"
     "urwid-readline"
   ];
