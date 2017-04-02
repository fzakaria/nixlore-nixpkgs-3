From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Add working package config
Date: Sun, 02 Apr 2017 22:23:12 +0000
Message-ID: <24578.patch.c8618d96ba94@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/c8618d96ba94ac03642b4611e92a3899c4c70dae
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-gcc/default.nix     |  88 ++++--
 .../format-error-fix.patch                    | 291 ++++++++++++++++++
 .../minorSOname.patch                         |   0
 .../no-nested-deprecated-warnings.patch       |   0
 .../arm-frc-linux-gnueabi-eglibc/default.nix  |  36 ++-
 .../default.nix                               |  14 +-
 .../default.nix                               |  16 +-
 7 files changed, 383 insertions(+), 62 deletions(-)
 mode change 100644 => 100755 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
 create mode 100644 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/format-error-fix.patch
 mode change 100644 => 100755 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch
 mode change 100644 => 100755 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch
 mode change 100644 => 100755 pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
 mode change 100644 => 100755 pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
 mode change 100644 => 100755 pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
old mode 100644
new mode 100755
index 6cf986c9b84a..62671c7cfb31
--- a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -1,4 +1,5 @@
-{stdenv, fetchurl, arm-frc-linux-gnueabi-binutils, arm-frc-linux-gnueabi-eglibc, elfutils, libmpc}:
+{stdenv, fetchurl, arm-frc-linux-gnueabi-binutils, arm-frc-linux-gnueabi-eglibc, arm-frc-linux-gnueabi-linux-api-headers, elfutils,
+libmpc, gmp, mpfr, zlib}:
 
 stdenv.mkDerivation rec {
   _target = "arm-frc-linux-gnueabi";
@@ -6,53 +7,74 @@ stdenv.mkDerivation rec {
   version = "4.9.4";
   name = "${_target}-gcc-${version}";
 
+  meta.priority = 4;
+
   src = fetchurl {
     url = "ftp://gcc.gnu.org/pub/gcc/releases/gcc-${version}/gcc-${version}.tar.bz2";
     sha256 = "6c11d292cd01b294f9f84c9a59c230d80e9e4a47e5c6355f046bb36d4f358092";
   };
 
-  buildInputs = [arm-frc-linux-gnueabi-binutils arm-frc-linux-gnueabi-eglibc elfutils libmpc];
+  buildInputs = [arm-frc-linux-gnueabi-binutils arm-frc-linux-gnueabi-eglibc arm-frc-linux-gnueabi-linux-api-headers elfutils libmpc gmp mpfr zlib];
 
   patches =
   [
     ./minorSOname.patch
     ./no-nested-deprecated-warnings.patch
+    ./format-error-fix.patch
   ];
 
-  configureFlagsArray = ''
-  --prefix=/usr
-  --program-prefix=${_target}-
-  --target=${_target}
-  --host=$CHOST
-  --build=$CHOST
-  --enable-shared
-  --disable-nls
-  --enable-threads=posix
-  --enable-languages=c,c++
-  --disable-multilib
-  --disable-multiarch
-  --with-sysroot=/usr/${_target}
-  --with-build-sysroot=/usr/${_target}
-  --with-as=/usr/bin/${_target}-as
-  --with-ld=/usr/bin/${_target}-ld
-  --with-cpu=cortex-a9
-  --with-float=softfp
-  --with-fpu=vfp
-  --with-specs='%{save-temps: -fverbose-asm} %{funwind-tables|fno-unwind-tables|mabi=*|ffreestanding|nostdlib:;:-funwind-tables}'
-  --enable-lto
-  --with-pkgversion='GCC-for-FRC'
-  --with-cloog
-  --enable-poison-system-directories
-  --enable-plugin
-  --with-system-zlib
-  --disable-libmudflap
+  configurePhase = ''
+    mkdir -p $out
+    cp -r ${arm-frc-linux-gnueabi-binutils}/* $out
+    chmod 755 $out -R
+
+    mkdir ../gcc-build
+    cd ../gcc-build
+
+    ../gcc-${version}/configure \
+    --prefix=/ \
+    --program-prefix=${_target}- \
+    --target=${_target} \
+    --host=$CHOST \
+    --build=$CHOST \
+    --enable-shared \
+    --disable-nls \
+    --enable-threads=posix \
+    --enable-languages=c,c++ \
+    --disable-multilib \
+    --disable-multiarch \
+    --with-sysroot=$out/${_target} \
+    --with-build-sysroot=$out/${_target} \
+    --with-as=${arm-frc-linux-gnueabi-binutils}/${_target}/bin/as \
+    --with-ld=${arm-frc-linux-gnueabi-binutils}/${_target}/bin/ld \
+    --with-cpu=cortex-a9 \
+    --with-float=softfp \
+    --with-fpu=vfp \
+    --with-specs='%{save-temps: -fverbose-asm} %{funwind-tables|fno-unwind-tables|mabi=*|ffreestanding|nostdlib:;:-funwind-tables}' \
+    --with-gmp=${gmp.dev} \
+    --with-mpfr=${mpfr.dev} \
+    --with-mpc=${libmpc} \
+    --enable-lto \
+    --with-pkgversion='GCC-for-FRC' \
+    --with-cloog \
+    --enable-poison-system-directories \
+    --enable-plugin \
+    --with-system-zlib \
+    --disable-libmudflap
   '';
 
-  buildFlags = ''
-    all-gcc all-target-libgcc all-target-libstdc++-v3
+  buildPhase = ''
+    cd ../gcc-build
+    make all-gcc all-target-libgcc all-target-libstdc++-v3
   '';
 
-  installTargets = ''
-    install-gcc install-target-libgcc install-target-libstdc++-v3
+  installPhase = ''
+    cd ../gcc-build
+    make DESTDIR=$out install-gcc install-target-libgcc install-target-libstdc++-v3
+    rm -rf $out/share/{man/man7,info}/
+
+    rm -rf "$out/share/gcc-${version}/python"
+
+    chmod 555 $out
   '';
 }
diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/format-error-fix.patch b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/format-error-fix.patch
new file mode 100644
index 000000000000..125f0d043d31
--- /dev/null
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/format-error-fix.patch
@@ -0,0 +1,291 @@
+diff --git gcc-4.9.4/gcc/c/c-convert.c gcc-4.9.4-patched/gcc/c/c-convert.c
+index 38bacda..90b9931 100644
+--- gcc-4.9.4/gcc/c/c-convert.c
++++ gcc-4.9.4-patched/gcc/c/c-convert.c
+@@ -79,7 +79,7 @@ convert (tree type, tree expr)
+   if ((invalid_conv_diag
+        = targetm.invalid_conversion (TREE_TYPE (expr), type)))
+     {
+-      error (invalid_conv_diag);
++      error ("%s", invalid_conv_diag);
+       return error_mark_node;
+     }
+ 
+diff --git gcc-4.9.4/gcc/c/c-decl.c gcc-4.9.4-patched/gcc/c/c-decl.c
+index 0751a52..dd45e93 100644
+--- gcc-4.9.4/gcc/c/c-decl.c
++++ gcc-4.9.4-patched/gcc/c/c-decl.c
+@@ -5699,7 +5699,7 @@ grokdeclarator (const struct c_declarator *declarator,
+ 	    errmsg = targetm.invalid_return_type (type);
+ 	    if (errmsg)
+ 	      {
+-		error (errmsg);
++		error ("%s", errmsg);
+ 		type = integer_type_node;
+ 	      }
+ 
+@@ -6480,7 +6480,7 @@ grokparms (struct c_arg_info *arg_info, bool funcdef_flag)
+ 	  errmsg = targetm.invalid_parameter_type (type);
+ 	  if (errmsg)
+ 	    {
+-	      error (errmsg);
++	      error ("%s", errmsg);
+ 	      TREE_VALUE (typelt) = error_mark_node;
+ 	      TREE_TYPE (parm) = error_mark_node;
+ 	      arg_types = NULL_TREE;
+diff --git gcc-4.9.4/gcc/c/c-typeck.c gcc-4.9.4-patched/gcc/c/c-typeck.c
+index 0b38bbd..d3ace1b 100644
+--- gcc-4.9.4/gcc/c/c-typeck.c
++++ gcc-4.9.4-patched/gcc/c/c-typeck.c
+@@ -3300,7 +3300,7 @@ convert_arguments (location_t loc, vec<location_t> arg_loc, tree typelist,
+       else if ((invalid_func_diag =
+ 		targetm.calls.invalid_arg_for_unprototyped_fn (typelist, fundecl, val)))
+ 	{
+-	  error (invalid_func_diag);
++	  error ("%s", invalid_func_diag);
+ 	  return -1;
+ 	}
+       else
+@@ -3799,7 +3799,7 @@ build_unary_op (location_t location,
+   if ((invalid_op_diag
+        = targetm.invalid_unary_op (code, TREE_TYPE (xarg))))
+     {
+-      error_at (location, invalid_op_diag);
++      error_at (location, "%s", invalid_op_diag);
+       return error_mark_node;
+     }
+ 
+@@ -10114,7 +10114,7 @@ build_binary_op (location_t location, enum tree_code code,
+   if ((invalid_op_diag
+        = targetm.invalid_binary_op (code, type0, type1)))
+     {
+-      error_at (location, invalid_op_diag);
++      error_at (location, "%s", invalid_op_diag);
+       return error_mark_node;
+     }
+ 
+diff --git gcc-4.9.4/gcc/collect2.c gcc-4.9.4-patched/gcc/collect2.c
+index 7a76a12..02e6903 100644
+--- gcc-4.9.4/gcc/collect2.c
++++ gcc-4.9.4-patched/gcc/collect2.c
+@@ -1992,7 +1992,7 @@ collect_execute (const char *prog, char **argv, const char *outname,
+ 	  fatal_error ("%s: %m", _(errmsg));
+ 	}
+       else
+-	fatal_error (errmsg);
++	fatal_error ("%s", errmsg);
+     }
+ 
+   free (response_arg);
+@@ -2543,7 +2543,7 @@ scan_prog_file (const char *prog_name, scanpass which_pass,
+ 	  fatal_error ("%s: %m", _(errmsg));
+ 	}
+       else
+-	fatal_error (errmsg);
++	fatal_error ("%s", errmsg);
+     }
+ 
+   int_handler  = (void (*) (int)) signal (SIGINT,  SIG_IGN);
+diff --git gcc-4.9.4/gcc/cp/cvt.c gcc-4.9.4-patched/gcc/cp/cvt.c
+index 4e6b3f7..3297c71 100644
+--- gcc-4.9.4/gcc/cp/cvt.c
++++ gcc-4.9.4-patched/gcc/cp/cvt.c
+@@ -682,7 +682,7 @@ ocp_convert (tree type, tree expr, int convtype, int flags,
+        = targetm.invalid_conversion (TREE_TYPE (expr), type)))
+     {
+       if (complain & tf_error)
+-	error (invalid_conv_diag);
++	error ("%s", invalid_conv_diag);
+       return error_mark_node;
+     }
+ 
+diff --git gcc-4.9.4/gcc/cp/decl.c gcc-4.9.4-patched/gcc/cp/decl.c
+index 74539ef..a8f3794 100644
+--- gcc-4.9.4/gcc/cp/decl.c
++++ gcc-4.9.4-patched/gcc/cp/decl.c
+@@ -9543,7 +9543,7 @@ grokdeclarator (const cp_declarator *declarator,
+ 	    errmsg = targetm.invalid_return_type (type);
+ 	    if (errmsg)
+ 	      {
+-		error (errmsg);
++		error ("%s", errmsg);
+ 		type = integer_type_node;
+ 	      }
+ 
+@@ -11120,7 +11120,7 @@ grokparms (tree parmlist, tree *parms)
+       if (type != error_mark_node
+ 	  && (errmsg = targetm.invalid_parameter_type (type)))
+ 	{
+-	  error (errmsg);
++	  error ("%s", errmsg);
+ 	  type = error_mark_node;
+ 	  TREE_TYPE (decl) = error_mark_node;
+ 	}
+diff --git gcc-4.9.4/gcc/cp/pt.c gcc-4.9.4-patched/gcc/cp/pt.c
+index e08a27d..dc47a75 100644
+--- gcc-4.9.4/gcc/cp/pt.c
++++ gcc-4.9.4-patched/gcc/cp/pt.c
+@@ -14227,7 +14227,7 @@ tsubst_copy_and_build (tree t,
+ 				     &error_msg,
+ 				     input_location);
+ 	if (error_msg)
+-	  error (error_msg);
++	  error ("%s", error_msg);
+ 	if (!function_p && identifier_p (decl))
+ 	  {
+ 	    if (complain & tf_error)
+diff --git gcc-4.9.4/gcc/cp/typeck.c gcc-4.9.4-patched/gcc/cp/typeck.c
+index 6ed9125..27f636d 100644
+--- gcc-4.9.4/gcc/cp/typeck.c
++++ gcc-4.9.4-patched/gcc/cp/typeck.c
+@@ -3993,7 +3993,7 @@ cp_build_binary_op (location_t location,
+        = targetm.invalid_binary_op (code, type0, type1)))
+     {
+       if (complain & tf_error)
+-	error (invalid_op_diag);
++	error ("%s", invalid_op_diag);
+       return error_mark_node;
+     }
+ 
+@@ -5586,7 +5586,7 @@ cp_build_unary_op (enum tree_code code, tree xarg, int noconvert,
+ 				   TREE_TYPE (xarg))))
+     {
+       if (complain & tf_error)
+-	error (invalid_op_diag);
++	error ("%s", invalid_op_diag);
+       return error_mark_node;
+     }
+ 
+diff --git gcc-4.9.4/gcc/dwarf2asm.c gcc-4.9.4-patched/gcc/dwarf2asm.c
+index 1372b23..ad9f44b 100644
+--- gcc-4.9.4/gcc/dwarf2asm.c
++++ gcc-4.9.4-patched/gcc/dwarf2asm.c
+@@ -164,7 +164,7 @@ dw2_asm_output_vms_delta (int size ATTRIBUTE_UNUSED,
+ #ifndef ASM_OUTPUT_DWARF_VMS_DELTA
+   /* VMS Delta is only special on ia64-vms, but this function also gets
+      called on alpha-vms so it has to do something sane.  */
+-  dw2_asm_output_delta (size, lab1, lab2, comment);
++  dw2_asm_output_delta (size, lab1, lab2, "%s", comment);
+ #else
+   ASM_OUTPUT_DWARF_VMS_DELTA (asm_out_file, size, lab1, lab2);
+   if (flag_debug_asm && comment)
+diff --git gcc-4.9.4/gcc/gcc.c gcc-4.9.4-patched/gcc/gcc.c
+index adbf0c4..15f6434 100644
+--- gcc-4.9.4/gcc/gcc.c
++++ gcc-4.9.4-patched/gcc/gcc.c
+@@ -2795,7 +2795,7 @@ execute (void)
+       if (errmsg != NULL)
+ 	{
+ 	  if (err == 0)
+-	    fatal_error (errmsg);
++	    fatal_error ("%s", errmsg);
+ 	  else
+ 	    {
+ 	      errno = err;
+diff --git gcc-4.9.4/gcc/lto-wrapper.c gcc-4.9.4-patched/gcc/lto-wrapper.c
+index 1607ab3..55252da 100644
+--- gcc-4.9.4/gcc/lto-wrapper.c
++++ gcc-4.9.4-patched/gcc/lto-wrapper.c
+@@ -192,10 +192,10 @@ collect_execute (char **argv)
+       if (err != 0)
+ 	{
+ 	  errno = err;
+-	  fatal_perror (errmsg);
++	  fatal_perror ("%s", errmsg);
+ 	}
+       else
+-	fatal (errmsg);
++	fatal ("%s", errmsg);
+     }
+ 
+   return pex;
+diff --git gcc-4.9.4/gcc/opts.c gcc-4.9.4-patched/gcc/opts.c
+index fbdebd7..7ca7844 100644
+--- gcc-4.9.4/gcc/opts.c
++++ gcc-4.9.4-patched/gcc/opts.c
+@@ -1055,7 +1055,7 @@ print_filtered_help (unsigned int include_flags,
+ 		      if (* (const char **) flag_var != NULL)
+ 			snprintf (new_help + strlen (new_help),
+ 				  sizeof (new_help) - strlen (new_help),
+-				  * (const char **) flag_var);
++				  "%s", * (const char **) flag_var);
+ 		    }
+ 		  else if (option->var_type == CLVC_ENUM)
+ 		    {
+@@ -1069,7 +1069,7 @@ print_filtered_help (unsigned int include_flags,
+ 			arg = _("[default]");
+ 		      snprintf (new_help + strlen (new_help),
+ 				sizeof (new_help) - strlen (new_help),
+-				arg);
++				"%s", arg);
+ 		    }
+ 		  else
+ 		    sprintf (new_help + strlen (new_help),
+diff --git gcc-4.9.4/gcc/tree-sra.c gcc-4.9.4-patched/gcc/tree-sra.c
+index 3659ff3..872b928 100644
+--- gcc-4.9.4/gcc/tree-sra.c
++++ gcc-4.9.4-patched/gcc/tree-sra.c
+@@ -3884,7 +3884,7 @@ dump_dereferences_table (FILE *f, const char *str, HOST_WIDE_INT *table)
+ {
+   basic_block bb;
+ 
+-  fprintf (dump_file, str);
++  fprintf (dump_file, "%s", str);
+   FOR_BB_BETWEEN (bb, ENTRY_BLOCK_PTR_FOR_FN (cfun),
+ 		  EXIT_BLOCK_PTR_FOR_FN (cfun), next_bb)
+     {
+diff --git gcc-4.9.4/gcc/tree-ssa-uninit.c gcc-4.9.4-patched/gcc/tree-ssa-uninit.c
+index eee83f7..79cae66 100644
+--- gcc-4.9.4/gcc/tree-ssa-uninit.c
++++ gcc-4.9.4-patched/gcc/tree-ssa-uninit.c
+@@ -751,7 +751,7 @@ dump_predicates (gimple usestmt, pred_chain_union preds,
+ {
+   size_t i, j;
+   pred_chain one_pred_chain = vNULL;
+-  fprintf (dump_file, msg);
++  fprintf (dump_file, "%s", msg);
+   print_gimple_stmt (dump_file, usestmt, 0, 0);
+   fprintf (dump_file, "is guarded by :\n\n");
+   size_t num_preds = preds.length ();
+diff --git gcc-4.9.4/libcpp/expr.c gcc-4.9.4-patched/libcpp/expr.c
+index 29cb0fa..9f67e76 100644
+--- gcc-4.9.4/libcpp/expr.c
++++ gcc-4.9.4-patched/libcpp/expr.c
+@@ -671,10 +671,10 @@ cpp_classify_number (cpp_reader *pfile, const cpp_token *token,
+ 
+ 	  if (CPP_OPTION (pfile, c99))
+             cpp_warning_with_line (pfile, CPP_W_LONG_LONG, virtual_location,
+-				   0, message);
++				   0, "%s", message);
+           else
+             cpp_pedwarning_with_line (pfile, CPP_W_LONG_LONG,
+-				      virtual_location, 0, message);
++				      virtual_location, 0, "%s", message);
+         }
+ 
+       result |= CPP_N_INTEGER;
+diff --git gcc-4.9.4/libcpp/macro.c gcc-4.9.4-patched/libcpp/macro.c
+index 11e50f4..97291b8 100644
+--- gcc-4.9.4/libcpp/macro.c
++++ gcc-4.9.4-patched/libcpp/macro.c
+@@ -2966,7 +2966,7 @@ create_iso_definition (cpp_reader *pfile, cpp_macro *macro)
+ 	     function-like macros, but not at the end.  */
+ 	  if (following_paste_op)
+ 	    {
+-	      cpp_error (pfile, CPP_DL_ERROR, paste_op_error_msg);
++	      cpp_error (pfile, CPP_DL_ERROR, "%s", paste_op_error_msg);
+ 	      return false;
+ 	    }
+ 	  break;
+@@ -2979,7 +2979,7 @@ create_iso_definition (cpp_reader *pfile, cpp_macro *macro)
+ 	     function-like macros, but not at the beginning.  */
+ 	  if (macro->count == 1)
+ 	    {
+-	      cpp_error (pfile, CPP_DL_ERROR, paste_op_error_msg);
++	      cpp_error (pfile, CPP_DL_ERROR, "%s", paste_op_error_msg);
+ 	      return false;
+ 	    }
+ 
+diff --git gcc-4.9.4-patched/mypatch.patch gcc-4.9.4-patched/mypatch.patch
+new file mode 100644
+index 0000000..e69de29
diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch
old mode 100644
new mode 100755
diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch
old mode 100644
new mode 100755
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
old mode 100644
new mode 100755
index 7c0fc513a106..da0e0937d424
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -2,51 +2,53 @@
 
 let
   _target = "arm-frc-linux-gnueabi";
-  _basever = "2.20-r0.56";
+  _basever = "2.21-r0.83";
   srcs = [
     (fetchurl {
-      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6_${_basever}_cortexa9-vfpv3.ipk";
-      sha256 = "3b01e811b0ec2f9b65ddb7dc672eb1e37199674a7d089a85ebc41e43e1ae1d8f";
+      url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/libc6_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "117058215440e258027bb9ff18db63c078d55288787dbedfcd5730c06c7a1ae9";
     })
     (fetchurl {
-      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-dev_${_basever}_cortexa9-vfpv3.ipk";
-      sha256 = "33d36bab1e9de066152818f52c98dee4f2cc883037c1a899e2ea7879d6ceedb1";
+      url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/libc6-dev_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "e28b05d498c1160949f51539270035e12c5bb9d75d68df1f5f111a8fc087f3a6";
     })
     (fetchurl {
-      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libcidn1_${_basever}_cortexa9-vfpv3.ipk";
-      sha256 = "bf0aeae26789ee0b0f96bd070e57f07300a16d6ab401b9816870b0e58bf42e1a";
+      url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/libcidn1_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "0f7372590abf69da54a9b7db8f944cf6c48d9ac8a091218ee60f84fdd9de2398";
     })
     (fetchurl {
-      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-thread-db_${_basever}_cortexa9-vfpv3.ipk";
-      sha256 = "c8988fbb87e6d1dda2d294045f746b11baa9ae41bafd867c2a716350992c7b31";
+      url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/libc6-thread-db_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "5a839498507a0b63165cb7a78234d7eb2ee2bb6a046bff586090f2e70e0e2bfb";
     })
     (fetchurl {
-      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-extra-nss_${_basever}_cortexa9-vfpv3.ipk";
-      sha256 = "f477236bdc534ac2d05f68671a3e108782acbfd68ed7e30408d5de2ff50b695f";
+      url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/libc6-extra-nss_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "d765d43c8ec95a4c64fa38eddf8cee848fd090d9cc5b9fcda6d2c9b03d2635c5";
     })
   ];
 in
 stdenv.mkDerivation rec {
-  version = "2.20";
+  version = "2.21";
   name = "${_target}-eglibc-${version}";
 
+  meta.priority = 2;
+
   sourceRoot = ".";
   inherit srcs;
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  buildInputs = [arm-frc-linux-gnueabi-linux-api-headers];
-
   unpackCmd = ''
       ar x $curSrc
       tar xf data.tar.gz
   '';
 
   installPhase = ''
-    mkdir -p $out/usr/${_target}
+    mkdir -p $out/${_target}
     rm -rf lib/eglibc
     find . \( -name .install -o -name ..install.cmd \) -delete
-    cp -r lib $out/usr/${_target}
-    cp -r usr $out/usr/${_target}
+    cp -r lib $out/${_target}
+    cp -r usr $out/${_target}
+
+    cp -r ${arm-frc-linux-gnueabi-linux-api-headers}/* $out
   '';
 }
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
old mode 100644
new mode 100755
index f83d9168dd18..3120b8daeec6
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -2,16 +2,18 @@
 
 let
   _target = "arm-frc-linux-gnueabi";
-  _basever = "3.16-r0.40";
+  _basever = "3.19-r0.36";
   src = fetchurl {
-    url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/linux-libc-headers-dev_${_basever}_cortexa9-vfpv3.ipk";
-    sha256 = "099b67fa1a2dea7730b1ec810fc61448b94459e68e9d640b02d095ffdebff2bb";
+    url = "http://download.ni.com/ni-linux-rt/feeds/2016/arm/ipk/cortexa9-vfpv3/linux-libc-headers-dev_${_basever}_cortexa9-vfpv3.ipk";
+    sha256 = "10066ddb9a19bf764a9a67919a7976478041e98c44c19308f076c78ecb07408c";
   };
 in
 stdenv.mkDerivation rec {
-  version = "3.16";
+  version = "3.19";
   name = "${_target}-linux-api-headers-${version}";
 
+  meta.priority = 1;
+
   sourceRoot = ".";
   inherit src;
 
@@ -23,8 +25,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/usr/${_target}/usr
+    mkdir -p $out/${_target}
     find . \( -name .install -o -name ..install.cmd \) -delete
-    cp -r ./* $out/usr/${_target}/usr
+    cp -r usr $out/${_target}
   '';
 }
diff --git a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
old mode 100644
new mode 100755
index 56824b0233bc..87ad7ae9e089
--- a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
+++ b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
@@ -1,24 +1,27 @@
-{stdenv, fetchurl, glibc, bison}:
+{stdenv, fetchurl, glibc, bison, arm-frc-linux-gnueabi-eglibc}:
 
 stdenv.mkDerivation rec {
   _target = "arm-frc-linux-gnueabi";
 
-  version = "2.27";
+  version = "2.28";
   name = "${_target}-binutils-${version}";
 
+  meta.priority = 3;
+
   src = fetchurl {
     url = "ftp://ftp.gnu.org/gnu/binutils/binutils-${version}.tar.bz2";
     sha256 = "369737ce51587f92466041a97ab7d2358c6d9e1b6490b3940eb09fb0a9a6ac88";
   };
 
-  nativeBuildInputs = [ bison ];
-  buildInputs = [glibc];
+  nativeBuildInputs = [ bison arm-frc-linux-gnueabi-eglibc ];
+  buildInputs = [ glibc ];
 
   configureFlags = ''
-    --prefix=/usr
+    --prefix=/
     --target=${_target}
     --with-pkgversion='GNU-Binutils-for-FRC'
     --with-sysroot=/usr/${_target}
+    --with-build-sysroot=/usr/${_target}
     --disable-multilib
     --disable-nls
     --enable-lto
@@ -30,11 +33,12 @@ stdenv.mkDerivation rec {
 
   postConfigure = ''
     make configure-host
-    make
   '';
 
   installPhase = ''
     make DESTDIR=$out install
     rm -rf $out/usr/share/info
+
+    cp -r ${arm-frc-linux-gnueabi-eglibc}/* $out
   '';
 }
