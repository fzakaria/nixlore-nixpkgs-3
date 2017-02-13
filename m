From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Mon, 13 Feb 2017 18:31:22 +0000
Message-ID: <8849.c279479377@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-279479377
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libSystem issue is down after doing:
```diff
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index 92c54d9..b0a42f3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -76,6 +76,12 @@ appleDerivation rec {
        /usr/lib/libSystem.dylib \
        -reexported_symbols_list ${./system_symbols}
 
+    cat ${./system_c_symbols} | egrep -v "(INODE64|NOCANCEL|_off32|_off64|_skip)" > system_c_symbols_i386
+    ld -macosx_version_min 10.7 -arch i386 -dylib \
+       -o $out/lib/system/libsystem_i386.dylib \
+       /usr/lib/libSystem.dylib \
+       -reexported_symbols_list system_c_symbols_i386
+
     libs=$(otool -arch x86_64 -L /usr/lib/libSystem.dylib | tail -n +3 | awk '{ print $1 }')
 
     for i in $libs; do
@@ -85,7 +91,7 @@ appleDerivation rec {
     done
 
     ld -macosx_version_min 10.7 -arch x86_64 -dylib \
-       -o $out/lib/libSystem.B.dylib \
+       -o $out/lib/libSystem.B.x86_64.dylib \
        -compatibility_version 1.0 \
        -current_version 1226.10.1 \
        -reexport_library $out/lib/system/libsystem_c.dylib \
@@ -93,6 +99,8 @@ appleDerivation rec {
        -reexport_library $out/lib/libSystem_internal.dylib \
        $args
 
+    lipo -create $out/lib/libSystem.B.x86_64.dylib $out/lib/system/libsystem_i386.dylib -output $out/lib/libSystem.B.dylib
+
     ln -s libSystem.B.dylib $out/lib/libSystem.dylib
 
     # Set up links to pretend we work like a conventional unix (Apple's design, not mine!)
```
I now get lesser amount of unresolved symbols:
```
ld: warning: ignoring file /nix/store/iaj3c86hv7ja98zhpc65agfmli9v2q9b-clang-3.9.1/bin/../lib/clang/3.9.1/lib/darwin/libclang_rt.osx.a, missing required architecture i386 in file /nix/store/iaj3c86hv7ja98zhpc65agfmli9v2q9b-clang-3.9.1/bin/../lib/clang/3.9.1/lib/darwin/libclang_rt.osx.a (2 slices)
Undefined symbols for architecture i386:
  "___bzero", referenced from:
      _parse_makefile in makedep-6dfae3.o
  "___error", referenced from:
      _create_dir in makedep-6dfae3.o
      _parse_file in makedep-6dfae3.o
      _create_temp_file in makedep-6dfae3.o
      _rename_temp_file in makedep-6dfae3.o
  "_fdopen$UNIX2003", referenced from:
      _create_temp_file in makedep-6dfae3.o
  "_fopen$UNIX2003", referenced from:
      _main in makedep-6dfae3.o
      _open_input_makefile in makedep-6dfae3.o
      _load_file in makedep-6dfae3.o
  "_fputs$UNIX2003", referenced from:
      _main in makedep-6dfae3.o
  "_free", referenced from:
      _get_expanded_make_variable in makedep-6dfae3.o
      _strmake in makedep-6dfae3.o
      _create_dir in makedep-6dfae3.o
      _parse_file in makedep-6dfae3.o
      _open_local_file in makedep-6dfae3.o
      _open_global_header in makedep-6dfae3.o
      _output_sources in makedep-6dfae3.o
      ...
  "_fwrite$UNIX2003", referenced from:
      _main in makedep-6dfae3.o
      _fatal_error in makedep-6dfae3.o
      _fatal_perror in makedep-6dfae3.o
  "_getpid", referenced from:
      _create_temp_file in makedep-6dfae3.o
  "_malloc", referenced from:
      _main in makedep-6dfae3.o
      _get_relative_path in makedep-6dfae3.o
      _parse_makefile in makedep-6dfae3.o
      _get_expanded_make_variable in makedep-6dfae3.o
      _get_line in makedep-6dfae3.o
      _strmake in makedep-6dfae3.o
      _add_generated_source in makedep-6dfae3.o
      ...
  "_mkdir", referenced from:
      _create_dir in makedep-6dfae3.o
  "_open$UNIX2003", referenced from:
      _create_temp_file in makedep-6dfae3.o
  "_realloc", referenced from:
      _main in makedep-6dfae3.o
      _set_make_variable in makedep-6dfae3.o
      _get_line in makedep-6dfae3.o
      _strmake in makedep-6dfae3.o
      _add_dependency in makedep-6dfae3.o
      _add_include in makedep-6dfae3.o
      _parse_pragma_directive in makedep-6dfae3.o
      ...
  "_rename", referenced from:
      _rename_temp_file in makedep-6dfae3.o
  "_unlink", referenced from:
      _main in makedep-6dfae3.o
      _cleanup_files in makedep-6dfae3.o
      _rename_temp_file in makedep-6dfae3.o
```
These must also come from the other ```libsystem_*.dylib```s. Though I'm not sure about these $UNIX2003 parts.
