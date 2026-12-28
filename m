From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] home-assistant.tests.withoutCheckDeps: don't check Python metadata
Date: Mon, 28 Dec 2026 20:14:48 +0000
Message-ID: <608646.patch.6bc8f11fcf51@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/6bc8f11fcf5187e43a7cfaccc8ab102993c46931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201448.xWov-BIIIF2Wx_fE8RRlSa0bRYHu5d5mcwtv-FiF2HQ@z>

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index f926c59f8b18..e7e1dc5ce353 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -421,6 +421,7 @@ python3Packages.buildPythonApplication rec {
       withoutCheckDeps = home-assistant.overridePythonAttrs {
         pname = "home-assistant-without-check-deps";
         doCheck = false;
+        dontCheckPythonMetadata = true;
       };
     };
   };
