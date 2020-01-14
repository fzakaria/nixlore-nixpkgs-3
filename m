From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: Unbreak replacing symlinks on macOS
Date: Tue, 14 Jan 2020 12:23:10 +0000
Message-ID: <77672.patch.1bea1a30b5d3@nixpkgs.nixlore.dev>
In-Reply-To: <77672@nixpkgs.nixlore.dev>
References: <77672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77672/commits/1bea1a30b5d372289595292c861cea0317a646b5
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a local installation on macOS, "cp -a" creates a write-protected
directory, which can't be renamed.  Do a "chmod +w" to unbreak.

Fixes #77671.
---
 pkgs/development/tools/vagrant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 4ef723c9a1fa..ea3382f3e706 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -33,6 +33,8 @@ let
       for gem in "$out"/lib/ruby/gems/*/gems/*; do
         cp -a "$gem/" "$gem.new"
         rm "$gem"
+        # needed on macOS, otherwise the mv yields permission denied 
+        chmod +w "$gem.new"
         mv "$gem.new" "$gem"
       done
     '';
