From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.agent-client-protocol: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:53 +0000
Message-ID: <585287.patch.05d41bd1e115@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/05d41bd1e115fdf9d2190b397a2f37398f02d8d9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../python-modules/agent-client-protocol/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index d25a7e8ffd02..a1a692a9477c 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -12,7 +12,7 @@
 
   # optional-dependencies
   httpx2,
-  logfire,
+  logfire-sdk,
   opentelemetry-sdk,
   starlette,
   websockets,
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ httpx2.optional-dependencies.http2;
     logfire = [
-      logfire
+      logfire-sdk
       opentelemetry-sdk
     ];
   };
