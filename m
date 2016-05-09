From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Just strip everything by default
Date: Mon, 09 May 2016 22:59:48 +0000
Message-ID: <15339.patch.c1d2b27e850c@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339/commits/c1d2b27e850cf2a942eecdcb7aab0a7952017497
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run strip of each file and discard expected failure types.
Also default to stripping the entire output.
---
 doc/stdenv.xml                          | 50 +++++++++++----
 pkgs/build-support/setup-hooks/strip.sh | 81 +++++++++++++++++++------
 2 files changed, 100 insertions(+), 31 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 68441ea9393a..cf17f36cb658 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -846,8 +846,9 @@ following:
   subdirectories of <envar>$out</envar> to
   <filename>share/</filename>.</para></listitem>
       
-  <listitem><para>It strips libraries and executables of debug
-  information.</para></listitem>
+  <listitem><para>It strips libraries and executables of debug information.
+  This step is crucial to remove references to build inputs.  It also reduces
+  the size of binaries.</para></listitem>
 
   <listitem><para>On Linux, it applies the <command>patchelf</command>
   command to ELF executables and libraries to remove unused
@@ -869,8 +870,27 @@ following:
 
   <varlistentry>
     <term><varname>dontStrip</varname></term>
-    <listitem><para>If set, libraries and executables are not
-    stripped.  By default, they are.</para></listitem>
+    <listitem><warning><para>Stripping is required to avoid propagating build
+    inputs as run-time dependencies.  Please ensure you understand the
+    implications before disabling stripping.  To disable stripping on selected
+    files of folders, see <varname>dontStripList</varname> or
+    <varname>strip{Debug,All}List</varname>.</para></warning><para>If set,
+    libraries and executables are not stripped.  By default, they are.
+    </para></listitem>
+  </varlistentry>
+
+  <varlistentry>
+    <term><varname>dontStripList</varname></term>
+    <listitem><para>List of paths that should not be stripped.  Bash patterns
+    are accepted, and are relative to the package's prefix.  For example,
+    <literal>["share" "modules/*.i" "bin/libannoying.so"]</literal> is an
+    acceptable value. By default it's empty.  Avoid trailing slashes as the
+    underlying <command>find</command> ignores such paths.</para>
+    <para>Two good reasons to add paths to this list are when
+    <command>strip</command> fails on the file, breaking the build, and when
+    the package requires the debug info. In the latter case, you should ensure
+    that the unstripped executable does not maintain reference to build inputs.
+    </para></listitem>
   </varlistentry>
 
   <varlistentry>
@@ -881,11 +901,12 @@ following:
 
   <varlistentry>
     <term><varname>stripAllList</varname></term>
-    <listitem><para>List of directories to search for libraries and
-    executables from which <emphasis>all</emphasis> symbols should be
-    stripped.  By default, it’s empty.  Stripping all symbols is
-    risky, since it may remove not just debug symbols but also ELF
-    information necessary for normal execution.</para></listitem>
+    <listitem><para>List of paths to search for libraries and executables from
+    which <emphasis>all</emphasis> symbols should be stripped.  See
+    <varname>dontStripList</varname> for detailed information about accepted
+    values.  By default, it’s empty.  Stripping all symbols is risky, since it
+    may remove not just debug symbols but also ELF information necessary for
+    normal execution.</para></listitem>
   </varlistentry>
 
   <varlistentry>
@@ -898,10 +919,13 @@ following:
 
   <varlistentry>
     <term><varname>stripDebugList</varname></term>
-    <listitem><para>List of directories to search for libraries and
-    executables from which only debugging-related symbols should be
-    stripped.  It defaults to <literal>lib bin
-    sbin</literal>.</para></listitem>
+    <listitem><para>List of paths to search for libraries and executables from
+    which only debugging-related symbols should be stripped. See
+    <varname>dontStripList</varname> for detailed information about accepted
+    values. By default, everything is stripped.  The same warning as for
+    <varname>dontStrip</varname> applies here.  For most purposes,
+    <varname>dontStripList</varname> should be used in place of this option.
+    </para></listitem>
   </varlistentry>
 
   <varlistentry>
diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index 6860c9b9cb9a..4d5324316174 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -4,33 +4,78 @@ fixupOutputHooks+=(_doStrip)
 
 _doStrip() {
     if [ -z "$dontStrip" ]; then
-        stripDebugList=${stripDebugList:-lib lib32 lib64 libexec bin sbin}
-        if [ -n "$stripDebugList" ]; then
-            stripDirs "$stripDebugList" "${stripDebugFlags:--S}"
-        fi
 
-        stripAllList=${stripAllList:-}
-        if [ -n "$stripAllList" ]; then
-            stripDirs "$stripAllList" "${stripAllFlags:--s}"
+        stripDirs "${stripDebugList:-*}" "${stripDebugFlags:--S}"
+
+        if [ -n "${stripAllList:-}" ]; then
+            stripDirs "${stripAllList:-}" "${stripAllFlags:--s}"
         fi
     fi
 }
 
 stripDirs() {
-    local dirs="$1"
     local stripFlags="$2"
-    local dirsNew=
 
-    for d in ${dirs}; do
-        if [ -d "$prefix/$d" ]; then
-            dirsNew="${dirsNew} $prefix/$d "
+    # Ensure $prefix is a directory
+    if [ -f "$prefix" ]; then
+        header "Stripping (with flags $stripFlags) the file ${prefix}."
+        echo -ne $prefix'\0' | stripAll "$stripFlags"
+        stopNest
+    fi
+    [ -d "$prefix" ] || return 0
+
+    # Ensure expansion occurs within $prefix/.
+    pushd "$prefix" >/dev/null
+        shopt -s dotglob
+        local stripDirs=( $1 )
+        local ignoreDirs=( $dontStripList )
+        shopt -u dotglob
+    popd >/dev/null
+    local debugIncluded= debugExcluded= p=
+
+    # `find` fails on missing paths. Remove them.
+    local roots=()
+    for p in "${stripDirs[@]}"; do
+        if [ -e "$prefix/$p" ]; then
+            roots+=( "$prefix/$p" )
+            debugIncluded="$debugIncluded${debugIncluded:+,}$p"
         fi
     done
-    dirs=${dirsNew}
+    [ "${#roots[@]}" -eq 0 ] && return 0
 
-    if [ -n "${dirs}" ]; then
-        header "stripping (with flags $stripFlags) in$dirs"
-        find $dirs -type f -print0 | xargs -0 ${xargsFlags:--r} strip $commonStripFlags $stripFlags || true
-        stopNest
-    fi
+    # Add ignored paths to find command.
+    local findArgs=( "${roots[@]}" )
+    for p in "${ignoreDirs[@]}"; do
+        if [ -e "$prefix/$p" ]; then
+            findArgs+=( "-path" "$prefix/$p" "-prune" "-o" )
+            debugExcluded="$debugExcluded $p"
+        fi
+    done
+
+    header "Stripping (with flags $stripFlags) in $prefix${debugIncluded:+"/{$debugIncluded}"}${debugExcluded:+", skipping$debugExcluded"}."
+    find "${findArgs[@]}" -type f -print0 | stripAll "$stripFlags"
+    stopNest
+}
+
+stripAll() {
+    local stripFlags="$1"
+
+    local _ls f stripOutput
+    while IFS= read -r -d $'\0' f; do
+        # Skip very small files, they make strip choke.
+        _ls=( $(ls -Ln "$f") )
+        [ "${_ls[4]}" -lt 4 ] && continue;
+
+        if stripOutput=$(strip $commonStripFlags $stripFlags "$f" 2>&1); then
+            echo "Stripped $f"
+        else
+            # Ignore failures on files that cannot be stripped.
+            [ "$stripOutput" = "strip:$f: File format not recognized" ] && continue
+            [ "$stripOutput" = "strip:$f: File truncated" ] && continue
+
+            [ -n "$stripOutput" ] && echo "$stripOutput"
+            echo "Strip failed on file $f"
+            false # fail !
+        fi
+    done
 }
