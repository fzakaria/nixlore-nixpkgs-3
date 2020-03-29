From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosManual and rogue service: document removal
Date: Sun, 29 Mar 2020 07:30:56 +0000
Message-ID: <83651.patch.cf227acaac34@nixpkgs.nixlore.dev>
In-Reply-To: <83651@nixpkgs.nixlore.dev>
References: <83651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83651/commits/cf227acaac346557503dea48697f6fa6561d3058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2003.xml | 10 ++++++++++
 nixos/modules/misc/documentation.nix       |  1 +
 nixos/modules/rename.nix                   |  1 +
 3 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 76b12af362f8..9b8ce64b5acd 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -757,6 +757,16 @@ auth required pam_succeed_if.so uid >= 1000 quiet
      </warning>
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The option <option>services.nixosManual.showManual</option> has been removed (and the module).
+	 You can use the <command>nixos-help</command> command instead, without security issues with the module's implementation.
+	 This applies in particular to the installation images.
+    </para>
+    <para>
+	 Similar module <option>services.rogue</option> was also removed (probably not used by anyone).
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 7ad4be9a02e6..3a62cd1de33f 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -75,6 +75,7 @@ in
     (mkRenamedOptionModule [ "programs" "info" "enable" ] [ "documentation" "info" "enable" ])
     (mkRenamedOptionModule [ "programs" "man"  "enable" ] [ "documentation" "man"  "enable" ])
     (mkRenamedOptionModule [ "services" "nixosManual" "enable" ] [ "documentation" "nixos" "enable" ])
+    (mkRemovedOptionModule [ "services" "nixosManual" "showManual" ] "Use nixos-help command instead.")
   ];
 
   options = {
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 410db8fd84e7..34d761cf83ec 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -48,6 +48,7 @@ with lib;
       systemd-logind API). Instead of using the module you can now
       simply add the brightnessctl package to environment.systemPackages.
     '')
+    (mkRemovedOptionModule [ "services" "rogue" ] "")
 
     # Do NOT add any option renames here, see top of the file
   ];
