From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] music-assistant: drop fastmcp_4 overrides
Date: Tue, 15 Sep 2026 07:15:00 +0000
Message-ID: <563493.patch.95c5f1a1445d@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/95c5f1a1445d24c0b18c18f042ff9a0bb2305509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071500.SzioQozZIXe8-332sRvVOQNjAd-n4ylmiJaEblfktEQ@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/mu/music-assistant/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index c95ba558f5f2..1826abfa9f90 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -16,10 +16,6 @@
 let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
-      fastmcp = final.fastmcp_4;
-
-      fastmcp-slim = final.fastmcp-slim_4;
-
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
       music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
