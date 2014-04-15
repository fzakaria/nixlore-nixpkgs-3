From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] Disable useFakeTime for smartmontools.
Date: Tue, 15 Apr 2014 14:02:40 +0000
Message-ID: <2281.patch.855843bf7481@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/855843bf74818ee6cce7f942dd33478b9681a9a5
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/smartmontools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 61150b127036..2c4cdbcccfde 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./no-dates-in-binary.patch ];
 
-  useFakeTime = 1;
+  # This package does not handle useFakeTime well
+  # useFakeTime = 1;
 
   meta = {
     description = "Tools for monitoring the health of hard drivers";
