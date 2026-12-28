From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/63] perlPackages.MooXCmd: 0.017 -> 1.002
Date: Mon, 28 Dec 2026 03:13:14 +0000
Message-ID: <608321.patch.9555914933a7@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/9555914933a7d7c42456b73931e1e130dccaea56
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f03dfa673775..fd0ce2a028f6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23907,20 +23907,21 @@ with self;
 
   MooXCmd = buildPerlPackage {
     pname = "MooX-Cmd";
-    version = "0.017";
+    version = "1.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Cmd-0.017.tar.gz";
-      hash = "sha256-lD/yjaqAiXMnx8X+xacQDPqsktrw+fl8OOOnfQCucPU=";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/MooX-Cmd-1.002.tar.gz";
+      hash = "sha256-PK2UHF1R73aS0YfyU1gLNYeknswAKke3Jj2oQ5cBrc4=";
     };
     propagatedBuildInputs = [
+      CaptureTiny
       ListMoreUtils
       ModulePluggable
+      ModuleRuntime
       Moo
       PackageStash
       ParamsUtil
       RegexpCommon
     ];
-    buildInputs = [ CaptureTiny ];
     meta = {
       description = "Giving an easy Moo style way to make command organized CLI apps";
       homepage = "https://metacpan.org/release/MooX-Cmd";
