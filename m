From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:08 +0000
Message-ID: <72244.patch.7b38d0fec961@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/7b38d0fec961f29d1a8f1541eeac64a63c58a46d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lua.org | 38 ++++++++++++++++++++++++++++++++
 doc/languages-frameworks/lua.xml | 36 ------------------------------
 2 files changed, 38 insertions(+), 36 deletions(-)
 create mode 100644 doc/languages-frameworks/lua.org
 delete mode 100644 doc/languages-frameworks/lua.xml

diff --git a/doc/languages-frameworks/lua.org b/doc/languages-frameworks/lua.org
new file mode 100644
index 000000000000..c1b1701326f5
--- /dev/null
+++ b/doc/languages-frameworks/lua.org
@@ -0,0 +1,38 @@
+* Lua
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-lua
+  :END:
+
+Lua packages are built by the =buildLuaPackage= function. This function
+is implemented in
+[[https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generic/default.nix][=pkgs/development/lua-modules/generic/default.nix=]]
+and works similarly to =buildPerlPackage=. (See
+[[#sec-language-perl][???]] for details.)
+
+Lua packages are defined in
+[[https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/lua-packages.nix][=pkgs/top-level/lua-packages.nix=]].
+Most of them are simple. For example:
+
+#+BEGIN_EXAMPLE
+  fileSystem = buildLuaPackage {
+    name = "filesystem-1.6.2";
+    src = fetchurl {
+      url = "https://github.com/keplerproject/luafilesystem/archive/v1_6_2.tar.gz";
+      sha256 = "1n8qdwa20ypbrny99vhkmx8q04zd2jjycdb5196xdhgvqzk10abz";
+    };
+    meta = {
+      homepage = "https://github.com/keplerproject/luafilesystem";
+      hydraPlatforms = stdenv.lib.platforms.linux;
+      maintainers = with maintainers; [ flosse ];
+    };
+  };
+#+END_EXAMPLE
+
+Though, more complicated package should be placed in a seperate file in
+[[https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules][=pkgs/development/lua-modules=]].
+
+Lua packages accept additional parameter =disabled=, which defines the
+condition of disabling package from luaPackages. For example, if package
+has =disabled= assigned to =lua.luaversion != "5.1"=, it will not be
+included in any luaPackages except lua51Packages, making it only be
+built for lua 5.1.
diff --git a/doc/languages-frameworks/lua.xml b/doc/languages-frameworks/lua.xml
deleted file mode 100644
index bcca6b737539..000000000000
--- a/doc/languages-frameworks/lua.xml
+++ /dev/null
@@ -1,36 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-lua">
- <title>Lua</title>
-
- <para>
-  Lua packages are built by the <varname>buildLuaPackage</varname> function. This function is implemented in <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generic/default.nix"> <filename>pkgs/development/lua-modules/generic/default.nix</filename></link> and works similarly to <varname>buildPerlPackage</varname>. (See <xref linkend="sec-language-perl"/> for details.)
- </para>
-
- <para>
-  Lua packages are defined in <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/lua-packages.nix"><filename>pkgs/top-level/lua-packages.nix</filename></link>. Most of them are simple. For example:
-<programlisting>
-fileSystem = buildLuaPackage {
-  name = "filesystem-1.6.2";
-  src = fetchurl {
-    url = "https://github.com/keplerproject/luafilesystem/archive/v1_6_2.tar.gz";
-    sha256 = "1n8qdwa20ypbrny99vhkmx8q04zd2jjycdb5196xdhgvqzk10abz";
-  };
-  meta = {
-    homepage = "https://github.com/keplerproject/luafilesystem";
-    hydraPlatforms = stdenv.lib.platforms.linux;
-    maintainers = with maintainers; [ flosse ];
-  };
-};
-</programlisting>
- </para>
-
- <para>
-  Though, more complicated package should be placed in a seperate file in <link
-  xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules"><filename>pkgs/development/lua-modules</filename></link>.
- </para>
-
- <para>
-  Lua packages accept additional parameter <varname>disabled</varname>, which defines the condition of disabling package from luaPackages. For example, if package has <varname>disabled</varname> assigned to <literal>lua.luaversion != "5.1"</literal>, it will not be included in any luaPackages except lua51Packages, making it only be built for lua 5.1.
- </para>
-</section>
