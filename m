From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitbucket-server-cli: limit binaries
Date: Tue, 03 Jan 2017 14:06:57 +0000
Message-ID: <21616.patch.e208b3bcf258@nixpkgs.nixlore.dev>
In-Reply-To: <21616@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616/commits/e208b3bcf2580c86ac8a4b9356c3ba1eebe259cc
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only show the binaries that are part of the main gem
---
 .../git-and-tools/bitbucket-server-cli/default.nix              | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix b/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
index bfdfaf2c868c..a3cf434360b9 100644
--- a/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
@@ -9,6 +9,8 @@ bundlerEnv rec {
   lockfile = ./Gemfile.lock;
   gemset = ./gemset.nix;
 
+  pname = "atlassian-stash";
+
   meta = with lib; {
     description = "A command line interface to interact with BitBucket Server (formerly Atlassian Stash)";
     homepage    = https://bitbucket.org/atlassian/bitbucket-server-cli;
