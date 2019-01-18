From: "Sergei Maximov" <s.b.maximov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add digest-sha3
Date: Fri, 18 Jan 2019 11:06:37 +0000
Message-ID: <54265.patch.05c8d5c88fbf@nixpkgs.nixlore.dev>
In-Reply-To: <54265@nixpkgs.nixlore.dev>
References: <54265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54265/commits/05c8d5c88fbf4f08c5a30ae2ad195b35dac13e18
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`digest-sha3` is a C-extension gem which fails to build on Nix because
it uses non-literals as format strings which is forbidden by the default
Nix hardening settings. There is a pull request to fix that ([1]), but
the gem seems to be abandoned.

This PR disables the "format" hardening for `digest-sha3`.

[1]: https://github.com/phusion/digest-sha3-ruby/pull/8
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index fd841563005e..cde0b90d6fe9 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -94,6 +94,10 @@ in
     '';
   };
 
+  digest-sha3 = attrs: {
+    hardeningDisable = [ "format" ];
+  };
+
   ethon = attrs: {
     dontBuild = false;
     postPatch = ''
