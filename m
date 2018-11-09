From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nscd: disable by default
Date: Fri, 09 Nov 2018 17:37:36 +0000
Message-ID: <50042.patch.942e37bf0948@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042/commits/942e37bf09488e8e8b98ec5e403016db4b78d553
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 7 +++++++
 nixos/modules/services/system/nscd.nix     | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index a0d0b40748c7..9e3cf90dad54 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -197,6 +197,13 @@
       these changes. Please review http://lucene.apache.org/solr/ carefully before upgrading.
     </para>
    </listitem>
+   <listitem>
+     <para>
+       The <varname>services.nscd.enable</varname> option now defaults to <literal>false</literal>,
+       since it can cause some obscure name resolution errors. If you want to use nscd, please
+       enable it explicitly.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index fd1570d11980..136d5d343a1a 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -19,7 +19,7 @@ in
 
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = "Whether to enable the Name Service Cache Daemon.";
       };
 
