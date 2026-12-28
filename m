From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/63] perl: vendor CPAN distributions before applying patches
Date: Mon, 28 Dec 2026 03:12:40 +0000
Message-ID: <608321.patch.a4cfabbdde02@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/a4cfabbdde029d41de4a8b3489471c7586279b17
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 2be556cb801f..7a224116b3bd 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (
 
     outputChecks.out.disallowedReferences = [ stdenv.cc ];
 
+    prePatch = replaceVendoredPerlDistributions;
     patches = commonPatches;
 
     # This is not done for native builds because pwd may need to come from
@@ -153,7 +154,6 @@ stdenv.mkDerivation (
               --replace "/bin/pwd" "$(type -P pwd)"
           ''
       )
-      + replaceVendoredPerlDistributions
       + ''
         # Perl's build system uses the src variable, and its value may end up in
         # the output in some cases (when cross-compiling).
