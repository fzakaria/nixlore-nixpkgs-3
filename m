From: "David Leung" <david@davidslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-sam-cli: Fix pyyaml override
Date: Sat, 25 May 2019 12:54:36 +0000
Message-ID: <62051.patch.93a90e1fbb7c@nixpkgs.nixlore.dev>
In-Reply-To: <62051@nixpkgs.nixlore.dev>
References: <62051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62051/commits/93a90e1fbb7c23e35465568cdc0f9d015c4c77ec
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 70fb86559d90..c4095a6f9b3c 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -59,6 +59,7 @@ buildPythonApplication rec {
   postPatch = ''
     substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==2.21.0"
     substituteInPlace requirements/base.txt --replace "six~=1.11.0" "six~=1.12.0"
+    substituteInPlace requirements/base.txt --replace "PyYAML~=3.12" "PyYAML~=5.1"
   '';
 
   meta = with lib; {
