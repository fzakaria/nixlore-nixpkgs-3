From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/manual: rename config-syntax.xml to options-mgmt.xml
Date: Fri, 15 Mar 2019 00:26:49 +0000
Message-ID: <57675.patch.22a862ae1099@nixpkgs.nixlore.dev>
In-Reply-To: <57675@nixpkgs.nixlore.dev>
References: <57675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57675/commits/22a862ae10993bf7a48f65829822fa2bb5262e28
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/config-syntax.xml    | 25 -------------------
 .../manual/configuration/configuration.xml    |  2 +-
 .../doc/manual/configuration/options-mgmt.xml | 25 +++++++++++++++++++
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 nixos/doc/manual/configuration/config-syntax.xml
 create mode 100644 nixos/doc/manual/configuration/options-mgmt.xml

diff --git a/nixos/doc/manual/configuration/config-syntax.xml b/nixos/doc/manual/configuration/config-syntax.xml
deleted file mode 100644
index 5ef498cf9ae3..000000000000
--- a/nixos/doc/manual/configuration/config-syntax.xml
+++ /dev/null
@@ -1,25 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         version="5.0"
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
- <xi:include href="config-file.xml" />
- <xi:include href="abstractions.xml" />
- <xi:include href="modularity.xml" />
- <xi:include href="summary.xml" />
-</chapter>
diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
index 507d28814ead..529591ad4a67 100644
--- a/nixos/doc/manual/configuration/configuration.xml
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -13,7 +13,7 @@
    effect after you run <command>nixos-rebuild</command>.
   </para>
  </partintro>
- <xi:include href="config-syntax.xml" />
+ <xi:include href="options-mgmt.xml" />
  <xi:include href="package-mgmt.xml" />
  <xi:include href="user-mgmt.xml" />
  <xi:include href="file-systems.xml" />
diff --git a/nixos/doc/manual/configuration/options-mgmt.xml b/nixos/doc/manual/configuration/options-mgmt.xml
new file mode 100644
index 000000000000..5ef498cf9ae3
--- /dev/null
+++ b/nixos/doc/manual/configuration/options-mgmt.xml
@@ -0,0 +1,25 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-configuration-syntax">
+ <title>Configuration Syntax</title>
+ <para>
+  The NixOS configuration file
+  <filename>/etc/nixos/configuration.nix</filename> is actually a <emphasis>Nix
+  expression</emphasis>, which is the Nix package manager’s purely functional
+  language for describing how to build packages and configurations. This means
+  you have all the expressive power of that language at your disposal,
+  including the ability to abstract over common patterns, which is very useful
+  when managing complex systems. The syntax and semantics of the Nix language
+  are fully described in the
+  <link
+xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
+  manual</link>, but here we give a short overview of the most important
+  constructs useful in NixOS configuration files.
+ </para>
+ <xi:include href="config-file.xml" />
+ <xi:include href="abstractions.xml" />
+ <xi:include href="modularity.xml" />
+ <xi:include href="summary.xml" />
+</chapter>
