From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perl-Socket: disable tests
Date: Mon, 04 Sep 2017 00:47:31 +0000
Message-ID: <28958.patch.e59a7f8ae538@nixpkgs.nixlore.dev>
In-Reply-To: <28958@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958/commits/e59a7f8ae538c9a92b3b1317dea59a3327101e84
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b6ee864e1155..219d87b1ee14 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11947,6 +11947,7 @@ let self = _self // overrides; _self = with self; {
       description = "Networking constants and support functions";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
+    doCheck = false;
   };
 
   Socket6 = buildPerlPackage rec {
