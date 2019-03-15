From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/manual: rename Configuration Syntax section to Options Management
Date: Fri, 15 Mar 2019 00:26:50 +0000
Message-ID: <57675.patch.b5136557a368@nixpkgs.nixlore.dev>
In-Reply-To: <57675@nixpkgs.nixlore.dev>
References: <57675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57675/commits/b5136557a368eba16167b55ee935be6ec3e3ac23
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/config-file.xml | 13 +++++++++++++
 .../doc/manual/configuration/options-mgmt.xml  | 18 ++----------------
 .../doc/manual/development/writing-modules.xml |  2 +-
 nixos/doc/manual/installation/installing.xml   |  2 +-
 4 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
index c77cfe137baa..ad7a7d905254 100644
--- a/nixos/doc/manual/configuration/config-file.xml
+++ b/nixos/doc/manual/configuration/config-file.xml
@@ -4,6 +4,19 @@
     version="5.0"
     xml:id="sec-configuration-file">
  <title>NixOS Configuration File</title>
+ <para>
+  The NixOS configuration file
+  <filename>/etc/nixos/configuration.nix</filename> is actually a <emphasis>Nix
+  expression</emphasis>, which is the Nix package manager’s purely functional
+  language for describing how to build packages and configurations. This means
+  you have all the expressive power of that language at your disposal,
+  including the ability to abstract over common patterns, which is very useful
+  when managing complex systems. The syntax and semantics of the Nix language
+  are fully described in the
+  <link xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">
+  Nix manual</link>, but here we give a short overview of the most important
+  constructs useful in NixOS configuration files.
+ </para>
 
  <para>
   The NixOS configuration file generally looks like this:
diff --git a/nixos/doc/manual/configuration/options-mgmt.xml b/nixos/doc/manual/configuration/options-mgmt.xml
index 5ef498cf9ae3..b90294964805 100644
--- a/nixos/doc/manual/configuration/options-mgmt.xml
+++ b/nixos/doc/manual/configuration/options-mgmt.xml
@@ -2,22 +2,8 @@
          xmlns:xlink="http://www.w3.org/1999/xlink"
          xmlns:xi="http://www.w3.org/2001/XInclude"
          version="5.0"
-         xml:id="sec-configuration-syntax">
- <title>Configuration Syntax</title>
- <para>
-  The NixOS configuration file
-  <filename>/etc/nixos/configuration.nix</filename> is actually a <emphasis>Nix
-  expression</emphasis>, which is the Nix package manager’s purely functional
-  language for describing how to build packages and configurations. This means
-  you have all the expressive power of that language at your disposal,
-  including the ability to abstract over common patterns, which is very useful
-  when managing complex systems. The syntax and semantics of the Nix language
-  are fully described in the
-  <link
-xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
-  manual</link>, but here we give a short overview of the most important
-  constructs useful in NixOS configuration files.
- </para>
+         xml:id="sec-options-management">
+ <title>Options Management</title>
  <xi:include href="config-file.xml" />
  <xi:include href="abstractions.xml" />
  <xi:include href="modularity.xml" />
diff --git a/nixos/doc/manual/development/writing-modules.xml b/nixos/doc/manual/development/writing-modules.xml
index bbf793bb0be9..6e269b3c3461 100644
--- a/nixos/doc/manual/development/writing-modules.xml
+++ b/nixos/doc/manual/development/writing-modules.xml
@@ -37,7 +37,7 @@ xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/et
  </para>
  <para xml:id="para-module-syn">
   In <xref
-linkend="sec-configuration-syntax"/>, we saw the following structure
+linkend="sec-configuration-file"/>, we saw the following structure
   of NixOS modules:
 <programlisting>
 { config, pkgs, ... }:
diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index f4f8d470f802..98c5eaa0d171 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -314,7 +314,7 @@
      <emphasis>declarative</emphasis> configuration model: you create or edit a
      description of the desired configuration of your system, and then NixOS
      takes care of making it happen. The syntax of the NixOS configuration file
-     is described in <xref linkend="sec-configuration-syntax"/>, while a list
+     is described in <xref linkend="sec-options-management"/>, while a list
      of available configuration options appears in
      <xref
     linkend="ch-options"/>. A minimal example is shown in
