From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] headroom: remove opentelemetry-api dependency relax
Date: Sun, 08 Nov 2026 22:59:57 +0000
Message-ID: <585167.patch.e555b3ae9209@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/e555b3ae92096598d71538915614f5190183e890
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed any more after the recent OpenTelemetry update.
---
 pkgs/by-name/he/headroom/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index 9e73032b7a28..0d94324456d6 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -141,10 +141,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
-  pythonRelaxDeps = [
-    # Upstream only raised these floors for CVE fixes
-    "opentelemetry-api"
-  ];
   inherit dependencies;
 
   nativeBuildInputs = [ pkg-config ];
