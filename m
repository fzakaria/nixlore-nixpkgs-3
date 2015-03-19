From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove unnecessary propagatedNativeBuildInputs from AppSqitch
Date: Thu, 19 Mar 2015 12:03:39 +0000
Message-ID: <6895.patch.63d54cf5b75e@nixpkgs.nixlore.dev>
In-Reply-To: <6895@nixpkgs.nixlore.dev>
References: <6895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6895/commits/63d54cf5b75ea6921cea70c97b1632278538af4a
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a96b05bd998c..ef3f24090412 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -236,11 +236,6 @@ let self = _self // overrides; _self = with self; {
       IPCSystemSimple ListMoreUtils Moo PathClass PerlIOutf8_strict StringFormatter
       StringShellQuote SubExporter TemplateTiny Throwable TryTiny TypeTiny URI
       URIdb libintlperl namespaceautoclean
-      # strictures ModuleRuntime DevelGlobalDestruction SubExporterProgressive
-      # ImportInto ExporterTiny DataOptList ParamsUtil SubInstall RoleTiny
-      # MooXTypesMooseLike ClassLoad ModuleImplementation ClassLoadXS
-      # BHooksEndOfScope namespaceclean PackageStash SubIdentify
-      # ClassMethodModifiers
     ];
     doCheck = false;  # Can't find home directory.
     meta = {
