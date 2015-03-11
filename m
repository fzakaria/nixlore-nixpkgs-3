From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add ModulePluggable dep to ConfigMVP Perl module
Date: Wed, 11 Mar 2015 04:04:49 +0000
Message-ID: <6751.patch.97de155ecdba@nixpkgs.nixlore.dev>
In-Reply-To: <6751@nixpkgs.nixlore.dev>
References: <6751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6751/commits/97de155ecdbae4b3e9eb80a047ddb479aa69c072
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9675c2278125..e715b18680e4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1557,7 +1557,7 @@ let self = _self // overrides; _self = with self; {
       sha256 = "10hc8v22mv56wqi6drpl4pw3r8y3xrgh80ayrb2gir80ah9s5bvi";
     };
     buildInputs = [ TestFatal ];
-    propagatedBuildInputs = [ ClassLoad Moose MooseXOneArgNew ParamsUtil RoleHasMessage RoleIdentifiable Throwable TieIxHash TryTiny ];
+    propagatedBuildInputs = [ ModulePluggable ClassLoad Moose MooseXOneArgNew ParamsUtil RoleHasMessage RoleIdentifiable Throwable TieIxHash TryTiny ];
     meta = {
       homepage = https://github.com/rjbs/config-mvp;
       description = "Multivalue-property package-oriented configuration";
