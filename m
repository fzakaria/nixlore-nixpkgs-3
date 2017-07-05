From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitAndTools.git-fame: use pname
Date: Wed, 05 Jul 2017 12:05:31 +0000
Message-ID: <27145.patch.35cb078d7857@nixpkgs.nixlore.dev>
In-Reply-To: <27145@nixpkgs.nixlore.dev>
References: <27145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145/commits/35cb078d7857f3a5de56f294eb8034b545294e79
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-fame/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-fame/default.nix b/pkgs/applications/version-management/git-and-tools/git-fame/default.nix
index a764ba62e9d9..eff8a38161ee 100644
--- a/pkgs/applications/version-management/git-and-tools/git-fame/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-fame/default.nix
@@ -1,10 +1,10 @@
 { lib, bundlerEnv, ruby, fetchFromGitHub }:
 
 bundlerEnv rec {
-  name = "git-fame-${version}";
-
-  version = "2.5.2";
   inherit ruby;
+
+  pname = "git_fame";
+
   gemdir = ./.;
 
   meta = with lib; {
