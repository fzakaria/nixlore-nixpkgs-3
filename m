From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] buildEnv: use perl.interpreter
Date: Sun, 23 Aug 2026 12:55:30 +0000
Message-ID: <555734.patch.f68b6983b5b1@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/f68b6983b5b1168012f3aee0ebe9890cfef48b09
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823125530.-i9dFNk0Z2QaGKs4oLUwcrXY1QJgERByBr9oVYTkq9c@z>

---
 pkgs/build-support/buildenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 4281e713613e..e34fcd7b87f6 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -144,7 +144,7 @@ lib.makeOverridable (
         allowSubstitutes = derivationArgs.allowSubstitutes or false;
 
         buildCommand = ''
-          ${buildPackages.perl}/bin/perl -w ${builder}
+          ${buildPackages.perl.interpreter} -w ${builder}
           eval "$postBuild"
         '';
 
