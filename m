From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] watson: skip python metadata check
Date: Sat, 02 Jan 2027 12:20:06 +0000
Message-ID: <610525.patch.0ca5fc5afe96@nixpkgs.nixlore.dev>
In-Reply-To: <610525@nixpkgs.nixlore.dev>
References: <610525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610525/commits/0ca5fc5afe96d6001ac758f9644f512ba01176de
X-GitHub-Login: phntxx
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
