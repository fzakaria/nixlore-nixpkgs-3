From: "Martijn Vermaat" <martijn@vermaat.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add haskellPackages.ShellCheck to all-packages.nix
Date: Sat, 04 Jun 2016 09:51:47 +0000
Message-ID: <15972.patch.3c41baac9d35@nixpkgs.nixlore.dev>
In-Reply-To: <15972@nixpkgs.nixlore.dev>
References: <15972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15972/commits/3c41baac9d355c82fd97c095e74aef2882f14c2b
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acbd820736f7..6a5f03743048 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6442,6 +6442,8 @@ in
   sbt = callPackage ../development/tools/build-managers/sbt { };
   simpleBuildTool = sbt;
 
+  shellcheck = self.haskellPackages.ShellCheck;
+
   sigrok-cli = callPackage ../development/tools/sigrok-cli { };
 
   simpleTpmPk11 = callPackage ../tools/security/simple-tpm-pk11 { };
