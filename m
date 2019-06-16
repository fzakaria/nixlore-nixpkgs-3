From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: add support for specifying additional nix paths
Date: Sun, 16 Jun 2019 11:12:51 +0000
Message-ID: <63201.patch.2445e30beffc@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201/commits/2445e30beffce0adff08f9c90202bbadc167151a
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a common pitfall for NixOS users to declare some additional nix
search paths by setting `nix.nixPath` not noticing that they are
removing the default search paths.

This change introduces the option `nix.extraNixPath` which can be used
to add paths to the list of search paths without overriding the
defaults. Users most likely want to use this since it is less likely
they'll have to resort fiddling the `NIX_PATH` environment variable
themselvs in order to repair their system.
---
 nixos/modules/services/misc/nix-daemon.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 8db3c44246f3..ecfd9a5e59c9 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -358,6 +358,19 @@ in
           The default Nix expression search path, used by the Nix
           evaluator to look up paths enclosed in angle brackets
           (e.g. <literal>&lt;nixpkgs&gt;</literal>).
+
+          If you want to add a non-standard search path and do not want
+          to deal with managing the defaults use <literal>nix.extraNixPath</literal>
+          instead.
+        '';
+      };
+
+      extraNixPath = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Like <literal>nix.nixPath</literal> but only appends additional
+          search paths.
         '';
       };
 
@@ -448,7 +461,7 @@ in
 
     # Set up the environment variables for running Nix.
     environment.sessionVariables = cfg.envVars //
-      { NIX_PATH = cfg.nixPath;
+      { NIX_PATH = cfg.nixPath ++ cfg.extraNixPath;
       };
 
     environment.extraInit = optionalString (!isNix20)
