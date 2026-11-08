From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] headroom: remove opentelemetry-api dependency relax
Date: Sun, 08 Nov 2026 22:59:57 +0000
Message-ID: <585167.patch.4e5618beb139@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/4e5618beb139079916d6b1ad4dd31477e8d1647f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed any more after the recent OpenTelemetry update.
---
 pkgs/by-name/he/headroom/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index f1b391792477..85ba48a986db 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -148,7 +148,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     # Upstream only raised these floors for CVE fixes
     "litellm"
-    "opentelemetry-api"
   ];
   inherit dependencies;
 
