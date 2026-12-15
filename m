From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xlife: unbreak on darwin
Date: Tue, 15 Dec 2026 02:52:43 +0000
Message-ID: <602615.patch.fb6e2e63c6fe@nixpkgs.nixlore.dev>
In-Reply-To: <602615@nixpkgs.nixlore.dev>
References: <602615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602615/commits/fb6e2e63c6fe0bdde826c2b4333f9602d2ab4f43
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xl/xlife/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index 71739db4b798..65aef7097d63 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -80,6 +80,5 @@ stdenv.mkDerivation (finalAttrs: {
       iedame
     ];
     mainProgram = "xlife";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
