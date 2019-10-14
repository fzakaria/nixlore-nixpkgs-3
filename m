From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: nixos.configuration.abstractions: Explore
Date: Mon, 14 Oct 2019 12:00:55 +0000
Message-ID: <71120.patch.a27788e9597c@nixpkgs.nixlore.dev>
In-Reply-To: <71120@nixpkgs.nixlore.dev>
References: <71120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71120/commits/a27788e9597c0f74c539c6005c992001ba830384
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explore nixos options using nix repl.
From: https://discourse.nixos.org/t/how-do-you-explore-a-nix-expression/4088/3
---
 nixos/doc/manual/configuration/modularity.xml | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 7ad0ae80a48a..d535330dc4d3 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -114,7 +114,7 @@ true
 </screen>
   Interactive exploration of the configuration is possible using <command>nix
   repl</command>, a read-eval-print loop for Nix expressions. A typical use:
-<screen>
+ <screen>
 <prompt>$ </prompt>nix repl '&lt;nixpkgs/nixos>'
 
 <prompt>nix-repl> </prompt>config.<xref linkend="opt-networking.hostName"/>
@@ -122,7 +122,26 @@ true
 
 <prompt>nix-repl> </prompt>map (x: x.hostName) config.<xref linkend="opt-services.httpd.virtualHosts"/>
 [ "example.org" "example.gov" ]
+
+# in which files is this particular option set 
+<prompt> nix-repl> </prompt> :p options.environment.shellAliases.files
+[ "/home/danbst/power-profile/profiles/base.nix" "/nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/config/shells-environment.nix" ]                   
+
+# what values are defined in respective files
+</prompt>nix-repl> </prompt>:p options.environment.shellAliases.definitions
+[ { nix-env = /home/danbst/power-profile/experimental/declarative-env.sh; t = "/home/danbst/dev/todo.txt-cli/todo.sh"; } { l = { _type = "override"; content = "ls -alh"; priority = 1000; }; ll = { _type = "override"; content = "ls -l"; priority = 1000; }; ls = { _type = "override"; content = "ls --color=tty"; priority = 1000; }; } ]   
+
+# in which files is this option created (declared)
+<prompt> nix-repl> </prompt>:p options.environment.shellAliases.declarations
+[ "/nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/config/shells-environment.nix" ]                                                                  
+
+
+# read option description in-place
+<prompt> nix-repl> </prompt> options.environment.shellAliases.description
+"An attribute set that maps aliases (the top level attribute names in\nthis option) to command strings or directly to build outputs. The\naliases are added to all users' shells.\nAliases mapped to <code>null</code> are ignored.\n"
+
 </screen>
+  
  </para>
 
  <para>
