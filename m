From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tree-wide: replace `texinfoInteractive` -> `texinfo.interactive`
Date: Sun, 05 Aug 2018 20:32:32 +0000
Message-ID: <44521.patch.dcc10649e68c@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521/commits/dcc10649e68c52405d69f9cdb33101605f171cba
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/configuration.xml                | 4 ++--
 nixos/modules/misc/documentation.nix | 2 +-
 pkgs/top-level/aliases.nix           | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index c91f38f30930..0d8d73371e1b 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -480,7 +480,7 @@ cp ${myProfile} $out/etc/profile.d/my-profile.sh
         jq
         nox
         silver-searcher
-        texinfoInteractive
+        texinfo.interactive
       ];
       pathsToLink = [ "/share/man" "/share/doc" "/share/info" "/bin" "/etc" ];
       extraOutputsToInstall = [ "man" "doc" "info" ];
@@ -501,7 +501,7 @@ cp ${myProfile} $out/etc/profile.d/my-profile.sh
     <literal>postBuild</literal> tells Nixpkgs to run a command after building
     the environment. In this case, <literal>install-info</literal> adds the
     installed info pages to <literal>dir</literal> which is GNU info's default
-    root node. Note that <literal>texinfoInteractive</literal> is added to the
+    root node. Note that <literal>texinfo.interactive</literal> is added to the
     environment to give the <literal>install-info</literal> command.
    </para>
   </section>
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index b482a5a67523..4b56d05c2014 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -79,7 +79,7 @@ let cfg = config.documentation; in
     })
 
     (mkIf cfg.info.enable {
-      environment.systemPackages = [ pkgs.texinfoInteractive ];
+      environment.systemPackages = [ pkgs.texinfo.interactive ];
       environment.pathsToLink = [ "/share/info" ];
       environment.extraOutputsToInstall = [ "info" ] ++ optional cfg.dev.enable "devinfo";
     })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f6c1b6155026..a76118078661 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -278,7 +278,7 @@ mapAliases ({
   tex-gyre-pagella-math = tex-gyre-math.pagella; # added 2018-04-03
   tex-gyre-schola-math = tex-gyre-math.schola; # added 2018-04-03
   tex-gyre-termes-math = tex-gyre-math.termes; # added 2018-04-03
-  texinfoInteractive = lib.hiPrio texinfo.interactive; # added 2018-03-25
+  texinfoInteractive = texinfo.interactive; # added 2018-03-25
   tftp_hpa = tftp-hpa; # added 2015-04-03
   trang = jing-trang; # added 2018-04-25
   transmission_gtk = transmission-gtk; # added 2018-01-06
