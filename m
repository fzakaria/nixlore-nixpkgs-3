From: "Marwan Aljubeh" <marwan.aljubeh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add iconv
Date: Thu, 08 Nov 2018 15:34:49 +0000
Message-ID: <49910.patch.f21c541666db@nixpkgs.nixlore.dev>
In-Reply-To: <49910@nixpkgs.nixlore.dev>
References: <49910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49910/commits/f21c541666db89dc4bdcb8b5ceda8a1907b747ad
X-GitHub-Login: maljub01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index b5aa0933c2e8..6f22b30f35fc 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -191,6 +191,10 @@ in
         [ darwin.apple_sdk.frameworks.CoreServices ];
   };
 
+  iconv = attrs: {
+    buildFlags = lib.optional stdenv.isDarwin "--with-iconv-dir=${libiconv}";
+  };
+
   # disable bundle install as it can't install anything in addition to what is
   # specified in pkgs/applications/misc/jekyll/Gemfile anyway. Also do chmod_R
   # to compensate for read-only files in site_template in nix store.
