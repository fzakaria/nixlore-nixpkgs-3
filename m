From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: Make it overridable.
Date: Mon, 12 Aug 2019 01:44:20 +0000
Message-ID: <66503.patch.cd6033ba97d5@nixpkgs.nixlore.dev>
In-Reply-To: <66503@nixpkgs.nixlore.dev>
References: <66503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66503/commits/cd6033ba97d5694824f1dd169df929af67f00650
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides a workaround for #66499, because this way
https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520277782

    self: super: {
      fetchurl = super.fetchurl.override (old: {
        curl = old.curl.override {
          gssSupport = false;
          # ...
        };
      });
    }

works as expected.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4096f24b5f2..a5b728c8e552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -273,7 +273,7 @@ in
   fetchhg = callPackage ../build-support/fetchhg { };
 
   # `fetchurl' downloads a file from the network.
-  fetchurl = import ../build-support/fetchurl {
+  fetchurl = makeOverridable (import ../build-support/fetchurl) {
     inherit lib stdenvNoCC;
     curl = buildPackages.curl.override rec {
       # break dependency cycles
