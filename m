From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] _3code: clarify upstream naming and maintainer metadata
Date: Wed, 22 Jul 2026 20:45:15 +0000
Message-ID: <544676.patch.75079e52d083@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/75079e52d08373a96c7757744f381e84d39bd3e0
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204515.2pgxLdDB2i5iSJQFgikY7LHQiHGl2UAY581SFgJxnjU@z>

Explain why the buildNimPackage adaptation preserves the official 3code
executable name, and use an explicit maintainer reference as suggested
in review.

https://github.com/capocasa/3code/blob/0.6.3/threecode.nimble

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/_3/_3code/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
index e93fb986be75..ffd23ed836a4 100644
--- a/pkgs/by-name/_3/_3code/package.nix
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -26,7 +26,7 @@ buildNimPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   postPatch = ''
-    # buildNimPackage discovers only the standard `bin` field.
+    # buildNimPackage only reads `bin`; upstream uses `namedBin` to install `3code`.
     substituteInPlace threecode.nimble \
       --replace-fail 'namedBin["threecode"] = "3code"' 'bin = @["threecode"]'
   '';
@@ -53,7 +53,7 @@ buildNimPackage (finalAttrs: {
     changelog = "https://github.com/capocasa/3code/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "3code";
-    maintainers = with lib.maintainers; [ rvveber ];
+    maintainers = [ lib.maintainers.rvveber ];
     platforms = lib.platforms.linux;
   };
 })
