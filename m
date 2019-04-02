From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] build-support/vm: centos7-x86_64: Update to 7.6.1810
Date: Tue, 02 Apr 2019 11:33:07 +0000
Message-ID: <58777.patch.706fce64f5f8@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/706fce64f5f822e5641f27c08e3cbdb6ad9abf5c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/build-support/vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index de6a5e3b62f9..ac19c07c956d 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -803,7 +803,7 @@ rec {
 
     # Note: no i386 release for 7.x
     centos7x86_64 =
-      let version = "7.4.1708";
+      let version = "7.6.1810";
       in rec {
         name = "centos-${version}-x86_64";
         fullName = "CentOS ${version} (x86_64)";
@@ -812,7 +812,7 @@ rec {
         urlPrefix = "http://mirror.centos.org/centos-7/${version}/os/x86_64";
         packagesList = fetchurl rec {
           url = "${urlPrefix}/repodata/${sha256}-primary.xml.gz";
-          sha256 = "b686d3a0f337323e656d9387b9a76ce6808b26255fc3a138b1a87d3b1cb95ed5";
+          sha256 = "25cd2c29e5adb2b6f8a5b091237dd9f760e97815b37f2557f2cd1c12a5f294f0";
         };
         archs = ["noarch" "x86_64"];
         packages = commonCentOSPackages ++ [ "procps-ng" ];
