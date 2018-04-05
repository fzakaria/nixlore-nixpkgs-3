From: "Philip Potter" <philip.g.potter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem: better error when multiple gemspecs found
Date: Thu, 05 Apr 2018 15:29:26 +0000
Message-ID: <38473.patch.72cfbd7c32a2@nixpkgs.nixlore.dev>
In-Reply-To: <38473@nixpkgs.nixlore.dev>
References: <38473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38473/commits/72cfbd7c32a282f2180b403ebb07920456770bc9
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are multiple gemspec files in
$out/${ruby.gemPath}/specifications/*.gemspec, the gem-post-build.rb
script fails with a confusing error message like this:

/nix/store/l5d3c049z5r1rgkavamz78g0p3r95w2z-gem-post-build.rb:19:in `read': No such file or directory @ rb_sysopen - /nix/store/qbr7dbshjbf64bfamy6987dmvr9h8znk-ruby2.4.3-keyring-0.4.1/lib/ruby/gems/2.4.0/specifications/gir_ffi-gnome_keyring-0.0.8.gemspec /nix/store/qbr7dbshjbf64bfamy6987dmvr9h8znk-ruby2.4.3-keyring-0.4.1/lib/ruby/gems/2.4.0/specifications/keyring-0.4.1.gemspec (Errno::ENOENT)

The problem is that it's been given a parameter which is several
filenames separated by spaces, but it's treating it as if it's one long
filename.

Under normal conditions, there should be exactly one gemspec, so this
isn't normally a problem.  However, if you don't declare all
dependencies correctly, `gem install` will detect missing dependencies
and tries to install them itself into the $out directory, resulting in
the multiple gemspecs problem.

This commit tries to make a clear error message, both stating the
symptom (multiple gemspecs) and possible cause (missing dependencies).
---
 pkgs/development/ruby-modules/gem/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index d00ce7fccf5c..53c50dce3c18 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -203,6 +203,11 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
 
     # write out metadata and binstubs
     spec=$(echo $out/${ruby.gemPath}/specifications/*.gemspec)
+    if [[ "$spec" =~ ( ) ]]; then
+      echo "failure: detected multiple gemspecs for $gempkg.  This can happen when not all dependencies are declared."
+      echo "gemspecs found: $spec"
+      exit 1
+    fi
     ruby ${./gem-post-build.rb} "$spec"
     ''}
 
