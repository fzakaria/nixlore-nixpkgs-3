From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watson: skip python metadata check
Date: Thu, 31 Dec 2026 11:04:40 +0000
Message-ID: <609780.patch.ebd60019c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <609780@nixpkgs.nixlore.dev>
References: <609780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609780/commits/ebd60019c1d292dd0fccbfd494c76e143e159f87
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows precedent of ranger:
https://github.com/NixOS/nixpkgs/pull/608207

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wa/watson/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix
index a587e2024581..045b297ff7c5 100644
--- a/pkgs/by-name/wa/watson/package.nix
+++ b/pkgs/by-name/wa/watson/package.nix
@@ -11,6 +11,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "2.1.0";
   pyproject = true;
 
+  # Python project is called td-watson
+  dontCheckPythonMetadata = true;
+
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "Watson";
