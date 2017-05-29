From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove gemflags, which is not needed, since we're overriding packages separately
Date: Mon, 29 May 2017 07:42:55 +0000
Message-ID: <26202.patch.de203ccb3100@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/de203ccb31000b32fb174be8d97563257ea81573
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-env/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index accb1a934500..57ca23d41436 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -10,7 +10,6 @@
 , pname ? null
 , gemdir ? null
 , gemfile ? null
-, gemflags ? null
 , lockfile ? null
 , gemset ? null
 , ruby ? defs.ruby
@@ -73,7 +72,6 @@ let
       inherit ruby;
       gemName = name;
       gemPath = map (gemName: gems."${gemName}") (attrs.dependencies or []);
-      buildFlags = gemflags;
     }));
 
   # We have to normalize the Gemfile.lock, otherwise bundler tries to be
