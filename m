From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: relax deprecated dependency
Date: Wed, 30 Dec 2026 11:37:36 +0000
Message-ID: <609399.patch.6b7b24cc586c@nixpkgs.nixlore.dev>
In-Reply-To: <609399@nixpkgs.nixlore.dev>
References: <609399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609399/commits/6b7b24cc586ca5ae28a767daf6078b7152d81715
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6, claude-sonnet-5-6)
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index ceeb16852d63..b34371d52744 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -74,6 +74,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "yamlcore"
     # lln-libparse versions follow yosys; the Python API is unchanged.
     "lln-libparse"
+    # librelane pins deprecated<2; deprecated.sphinx.deprecated still takes the same arguments.
+    "deprecated"
   ];
 
   dependencies = with python3Packages; [
