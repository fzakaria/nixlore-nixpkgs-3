From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] patchDestktopFileExecHook: add doc
Date: Tue, 03 Sep 2019 23:23:07 +0000
Message-ID: <68035.patch.dfb22e641893@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/dfb22e6418930a4da12fc9ddde9775a36028db8c
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index fe5929656565..af8f6cdacef1 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2791,6 +2791,28 @@ nativeBuildInputs = [ breakpointHook ];
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      patchDesktopFileExecHook
+     </term>
+     <listitem>
+      <para>
+       This setup hook patches the <literal>Exec=</literal> clauses of all
+       desktop files in <literal>$out/share/applications</literal> to use an
+       absolute path to the executable.
+      </para>
+      <para>
+       The corresponding executables must reside in <literal>$out/bin</literal> or be
+       provided by one of the <envar>buildInputs</envar> for substitution to
+       work.
+      </para>
+      <para>
+       If the package provides desktop files in a non-standard location, you
+       can call <command>patchDesktopFileExecIn</command> with the folder where
+       they are located as an argument.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       unzip
