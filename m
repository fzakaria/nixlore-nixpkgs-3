From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Put slurp in correct position in all-packages
Date: Fri, 25 Jan 2019 08:38:43 +0000
Message-ID: <54568.patch.d26acb339ab0@nixpkgs.nixlore.dev>
In-Reply-To: <54568@nixpkgs.nixlore.dev>
References: <54568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54568/commits/d26acb339ab0a98efa9969adf9925085fe844fce
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cde759b36d38..7dc8ca329358 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14138,8 +14138,6 @@ in
 
   slurm-spank-x11 = callPackage ../servers/computing/slurm-spank-x11 { };
 
-  slurp = callPackage ../tools/misc/slurp { };
-
   systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
 
   inherit (callPackages ../servers/http/tomcat { })
@@ -19307,6 +19305,8 @@ in
 
   slrn = callPackage ../applications/networking/newsreaders/slrn { };
 
+  slurp = callPackage ../tools/misc/slurp { };
+
   sniproxy = callPackage ../applications/networking/sniproxy { };
 
   sooperlooper = callPackage ../applications/audio/sooperlooper { };
