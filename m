From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskell.compiler.ghc622Bootstrap: support x86_64-freebsd
Date: Mon, 21 Dec 2026 10:53:51 +0000
Message-ID: <605435.patch.90d9dfa40760@nixpkgs.nixlore.dev>
In-Reply-To: <605435@nixpkgs.nixlore.dev>
References: <605435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605435/commits/90d9dfa40760af88750d0f7c4216f4119bcc61c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.2.2/base.nix    |   2 +-
 .../compilers/ghc/bootstrap/6.2.2/boot.nix    |   2 +-
 .../ghc/bootstrap/6.2.2/clang-cpp.patch       | 165 ++++++++++++++++++
 .../6.2.2/configure-x86_64-freebsd.patch      |  41 +++++
 .../compilers/ghc/bootstrap/6.2.2/inst.nix    |  20 ++-
 .../ghc/bootstrap/6.2.2/lndir-varargs.patch   |  23 +++
 .../6.2.2/rts-mmap-exact-freebsd.patch        |  38 ++++
 .../compilers/ghc/bootstrap/6.2.2/rts.nix     |  11 +-
 .../compilers/ghc/bootstrap/6.2.2/stage1.nix  |   2 +-
 .../compilers/ghc/bootstrap/6.2.2/stage2.nix  |  10 +-
 .../compilers/ghc/bootstrap/6.2.2/tree.nix    |  25 ++-
 .../compilers/ghc/bootstrap/default.nix       |  17 +-
 .../ghc/bootstrap/ghc-bootstrap-cc.patch      |  28 +++
 .../ghc/bootstrap/gmp-t-sqrlo-scratch.patch   |  17 ++
 .../compilers/ghc/bootstrap/gmp.nix           |  10 ++
 15 files changed, 383 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/clang-cpp.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-x86_64-freebsd.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/lndir-varargs.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-mmap-exact-freebsd.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/ghc-bootstrap-cc.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/gmp-t-sqrlo-scratch.patch

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
index 1d5122d0c415..6e3dad8706f8 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
 
-    ulimit -s unlimited
+    ulimit -s hard
     ${lib.getExe tree.genprimopcode} --make-haskell-wrappers \
       < ${tree}/ghc/compiler/prelude/primops.txt > GHC/PrimopWrappers.hs
     # HsBase.h has K&R definitions
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
index 6ceb154ee08e..88d5d890e975 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
 
-    ulimit -s unlimited
+    ulimit -s hard
     ghc() { ${lib.getExe stage3} -B${stage3}/topdir -v1 "$@"; }
     mkdir ghc-pkg-obj parsec-obj parsec-hi
     ghc --make -cpp -DPKG_TOOL -DWANT_PRETTY -O -I${ghcPkgSrc} -i${ghcPkgSrc} \
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/clang-cpp.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/clang-cpp.patch
new file mode 100644
index 000000000000..17f4fde8a1fe
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/clang-cpp.patch
@@ -0,0 +1,165 @@
+GHC 6.2.2 preprocesses Haskell source with the C compiler's preprocessor in
+traditional mode, as C, and the sources rely on three ways in which GNU cpp
+differs from clang's there.  clang takes a # after leading whitespace for a
+directive, so the closing #-} of a pragma on a line of its own stops it.  It
+expands a function-like macro only when the ( follows the name directly, so
+ASSERT (e) stays in the source.  After a macro call over several lines, or a
+line that ends in a backslash, it indents the next line by its column in
+bytes, which counts a tab as one, where GNU cpp keeps the line's own tabs.
+The driver now preprocesses Haskell source as assembler-with-cpp, as later
+GHCs do for clang, which passes such lines through; the macro calls of the
+modules this build compiles lose the space; and the three lines of code that
+follow such a call or line are indented with spaces.  With gcc, every module
+but DriverPipeline, UniqFM, Simplify and SetLevels preprocesses to the same
+text as before, byte for byte, and the last three to the same layout.
+
+--- a/ghc/compiler/absCSyn/PprAbsC.lhs
++++ b/ghc/compiler/absCSyn/PprAbsC.lhs
+@@ -386,13 +386,13 @@ pprAbsC stmt@(CCallTypedef is_tdef (CCallSpec op_str cconv _) uniq results args)
+       -- all others should be non-void
+      non_void_args =
+ 	let nvas = init args
+-	in ASSERT (all non_void nvas) nvas
++	in ASSERT(all non_void nvas) nvas
+ 
+       -- there will usually be two results: a (void) state which we
+       -- should ignore and a (possibly void) result.
+      non_void_results =
+ 	let nvrs = grab_non_void_amodes results
+-	in ASSERT (listLengthCmp nvrs 1 /= GT) nvrs
++	in ASSERT(listLengthCmp nvrs 1 /= GT) nvrs
+ 
+ pprAbsC (CCodeBlock lbl abs_C) _
+   = if not (isJust(nonemptyAbsC abs_C)) then
+@@ -925,14 +925,14 @@ pprFCall call uniq args results vol_regs
+ 
+     non_void_args = 
+ 	let nvas = init args
+-	in ASSERT2 ( all non_void nvas, ppr call <+> hsep (map pprAmode args) )
++	in ASSERT2( all non_void nvas, ppr call <+> hsep (map pprAmode args) )
+ 	nvas
+     -- the last argument will be the "I/O world" token (a VoidRep)
+     -- all others should be non-void
+ 
+     non_void_results =
+ 	let nvrs = grab_non_void_amodes results
+-	in ASSERT (forDotnet || listLengthCmp nvrs 1 /= GT) nvrs
++	in ASSERT(forDotnet || listLengthCmp nvrs 1 /= GT) nvrs
+     -- there will usually be two results: a (void) state which we
+     -- should ignore and a (possibly void) result.
+ 
+--- a/ghc/compiler/codeGen/ClosureInfo.lhs
++++ b/ghc/compiler/codeGen/ClosureInfo.lhs
+@@ -730,7 +730,7 @@ getEntryConvention name lf_info arg_kinds
+ 		JumpToIt (thunkEntryLabel name std_form_info updatable)
+ 
+ 	LFUnknown True  -> SlowCall -- might be a function
+-	LFUnknown False -> ASSERT2 (null arg_kinds, ppr name <+> ppr arg_kinds) EnterIt -- not a function
++	LFUnknown False -> ASSERT2(null arg_kinds, ppr name <+> ppr arg_kinds) EnterIt -- not a function
+ 
+ 	LFBlackHole _ -> SlowCall -- Presumably the black hole has by now
+ 				  -- been updated, but we don't know with
+--- a/ghc/compiler/deSugar/DsExpr.lhs
++++ b/ghc/compiler/deSugar/DsExpr.lhs
+@@ -106,7 +106,7 @@ dsLet (IPBinds binds) body
+ -- Silently ignore INLINE pragmas...
+ dsLet bind@(MonoBind (AbsBinds [] [] exports inlines binds) sigs is_rec) body
+   | or [isUnLiftedType (idType g) | (_, g, l) <- exports]
+-  = ASSERT (case is_rec of {NonRecursive -> True; other -> False})
++  = ASSERT(case is_rec of {NonRecursive -> True; other -> False})
+ 	-- Unlifted bindings are always non-recursive
+ 	-- and are always a Fun or Pat monobind
+ 	--
+--- a/ghc/compiler/main/DriverPipeline.hs
++++ b/ghc/compiler/main/DriverPipeline.hs
+@@ -507,8 +507,11 @@ runPhase Cpp basename suff input_fn get_output_fn maybe_loc
+ 			    ++ map SysTools.Option hs_src_cpp_opts
+ 			    ++ map SysTools.Option hscpp_opts
+ 			    ++ map SysTools.Option md_c_flags
++			    -- Preprocess as assembler-with-cpp, as later GHCs do: in C,
++			    -- clang takes a # after leading whitespace, as in a closing
++			    -- #-}, for a directive
+ 			    ++ [ SysTools.Option     "-x"
+-			       , SysTools.Option     "c"
++			       , SysTools.Option     "assembler-with-cpp"
+ 			       , SysTools.Option     input_fn
+ 	-- We hackily use Option instead of FileOption here, so that the file
+ 	-- name is not back-slashed on Windows.  cpp is capable of
+--- a/ghc/compiler/parser/RdrHsSyn.lhs
++++ b/ghc/compiler/parser/RdrHsSyn.lhs
+@@ -778,9 +778,9 @@ parseCImport :: FastString
+ 	     -> P ForeignImport
+ parseCImport entity cconv safety v
+   -- FIXME: we should allow white space around `dynamic' and `wrapper' -=chak
+-  | entity == FSLIT ("dynamic") = 
++  | entity == FSLIT("dynamic") = 
+     return $ CImport cconv safety nilFS nilFS (CFunction DynamicTarget)
+-  | entity == FSLIT ("wrapper") =
++  | entity == FSLIT("wrapper") =
+     return $ CImport cconv safety nilFS nilFS CWrapper
+   | otherwise		       = parse0 (unpackFS entity)
+     where
+--- a/ghc/compiler/rename/RnEnv.lhs
++++ b/ghc/compiler/rename/RnEnv.lhs
+@@ -422,7 +422,7 @@ lookupQualifiedName rdr_name
+     	   avail	     <- avails,
+     	   name 	     <- availNames avail,
+     	   nameOccName name == occ ] of
+-      (n:ns) -> ASSERT (null ns) returnM n
++      (n:ns) -> ASSERT(null ns) returnM n
+       _      -> unboundName rdr_name
+ 
+ lookupSrcName :: RdrName -> TcRn m Name
+--- a/ghc/compiler/simplCore/SetLevels.lhs
++++ b/ghc/compiler/simplCore/SetLevels.lhs
+@@ -773,7 +773,7 @@ absVarsOf dest_lvl (_, lvl_env, _, id_env) v
+     zap v | isId v = WARN( workerExists (idWorkerInfo v) ||
+ 		           not (isEmptyCoreRules (idSpecialisation v)),
+ 		           text "absVarsOf: discarding info on" <+> ppr v )
+-		     setIdInfo v vanillaIdInfo
++                     setIdInfo v vanillaIdInfo
+ 	  | otherwise = v
+ \end{code}
+ 
+--- a/ghc/compiler/simplCore/Simplify.lhs
++++ b/ghc/compiler/simplCore/Simplify.lhs
+@@ -913,7 +913,7 @@ simplVar env var cont
+ 	ContEx se e     -> simplExprF (setSubstEnv env se) e cont
+ 	DoneId var1 occ -> WARN( not (isInScope var1 (getSubst env)) && mustHaveLocalBinding var1,
+ 				 text "simplVar:" <+> ppr var )
+-			   completeCall (zapSubstEnv env) var1 occ cont
++                           completeCall (zapSubstEnv env) var1 occ cont
+ 		-- The template is already simplified, so don't re-substitute.
+ 		-- This is VITAL.  Consider
+ 		--	let x = e in
+--- a/ghc/compiler/stgSyn/CoreToStg.lhs
++++ b/ghc/compiler/stgSyn/CoreToStg.lhs
+@@ -218,7 +218,7 @@ consistentCafInfo id bind
+   | occNameFS (nameOccName (idName id)) == FSLIT("sat")
+   = safe
+   | otherwise
+-  = WARN (not exact, ppr id) safe
++  = WARN(not exact, ppr id) safe
+   where
+ 	safe  = id_marked_caffy || not binding_is_caffy
+ 	exact = id_marked_caffy == binding_is_caffy
+@@ -1042,7 +1042,7 @@ getFVSet :: FreeVarsInfo -> VarSet
+ getFVSet fvs = mkVarSet (getFVs fvs)
+ 
+ plusFVInfo (id1,hb1,info1) (id2,hb2,info2)
+-  = ASSERT (id1 == id2 && hb1 `check_eq_how_bound` hb2)
++  = ASSERT(id1 == id2 && hb1 `check_eq_how_bound` hb2)
+     (id1, hb1, combineStgBinderInfo info1 info2)
+ 
+ #ifdef DEBUG
+--- a/ghc/compiler/utils/UniqFM.lhs
++++ b/ghc/compiler/utils/UniqFM.lhs
+@@ -334,7 +334,7 @@ plusUFM_C f fm1 fm2	= mix_trees fm1 fm2
+ 		--     t1   t2	    t1'	  t2'		      t1   t2 + j'
+ 		--						       / \
+ 		--						     t1'  t2'
+-	  mix_branches (LeftRoot Leftt) -- | trace "LL" True
++          mix_branches (LeftRoot Leftt) -- | trace "LL" True
+ 	    = mkSLNodeUFM
+ 		(NodeUFMData j p)
+ 		(mix_trees t1 right_t)
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-x86_64-freebsd.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-x86_64-freebsd.patch
new file mode 100644
index 000000000000..7b779501b087
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-x86_64-freebsd.patch
@@ -0,0 +1,41 @@
+An x86-64 FreeBSD entry in configure's platform table, which knows FreeBSD
+only on Alpha and i386 and otherwise stops with "Unrecognised platform".  It
+is the x86_64-*-linux* entry with the OS changed.  configure is patched after
+configure.ac, so that make does not try to regenerate it.
+
+--- a/configure.ac
++++ b/configure.ac
+@@ -233,6 +233,15 @@
+         HostVendor_CPP='unknown'
+         HostOS_CPP='linux'
+ 	;;
++x86_64-*-freebsd*)
++        HostPlatform=x86_64-unknown-freebsd
++        TargetPlatform=x86_64-unknown-freebsd
++        BuildPlatform=x86_64-unknown-freebsd
++        HostPlatform_CPP='x86_64_unknown_freebsd'
++        HostArch_CPP='x86_64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='freebsd'
++        ;;
+ m68k-*-linux*)
+         HostPlatform=m68k-unknown-linux # hack again
+         TargetPlatform=m68k-unknown-linux                    
+--- a/configure
++++ b/configure
+@@ -1634,6 +1634,15 @@
+         HostVendor_CPP='unknown'
+         HostOS_CPP='linux'
+ 	;;
++x86_64-*-freebsd*)
++        HostPlatform=x86_64-unknown-freebsd
++        TargetPlatform=x86_64-unknown-freebsd
++        BuildPlatform=x86_64-unknown-freebsd
++        HostPlatform_CPP='x86_64_unknown_freebsd'
++        HostArch_CPP='x86_64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='freebsd'
++        ;;
+ m68k-*-linux*)
+         HostPlatform=m68k-unknown-linux # hack again
+         TargetPlatform=m68k-unknown-linux
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
index 4da372cb18cd..6c0ddac3e42c 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
@@ -25,7 +25,8 @@
 }:
 
 let
-  platform = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-linux";
+  inherit (stdenv.hostPlatform.parsed) cpu kernel;
+  platform = "${cpu.name}-unknown-${kernel.name}";
 in
 stdenv.mkDerivation {
   pname = "ghc";
@@ -38,12 +39,22 @@ stdenv.mkDerivation {
     ./execvpe-glibc.patch
     (replaceVars ./rts-package-conf.patch { gmp = lib.getLib gmp; })
     ./fptools-make-errors.patch
+    # Haskell source that clang preprocesses as GNU cpp does, and C that it
+    # compiles
+    ./clang-cpp.patch
+    ./lndir-varargs.patch
   ]
   # 6.2.2 predates AArch64 and RISC-V: its configure entries and the runtime's
   # heap address
   ++ lib.optionals (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64) [
     ./configure-aarch64-riscv64.patch
     ./rts-heap-base-aarch64-riscv64.patch
+  ]
+  # and knows FreeBSD only on Alpha and i386, and FreeBSD's mmap moves the
+  # runtime's heap address
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    ./configure-x86_64-freebsd.patch
+    ./rts-mmap-exact-freebsd.patch
   ];
 
   # The chain's runtime patches come first
@@ -68,10 +79,11 @@ stdenv.mkDerivation {
 
   env = boot.nonPie;
 
-  # The installed compiler runs gcc by the path given here
+  # The installed compiler runs the C compiler by the path given here.  On
+  # FreeBSD, lib.getExe stdenv.cc names a program the wrapper does not have.
   configureFlags = [
     "--with-ghc=${lib.getExe boot}"
-    "--with-gcc=${lib.getExe stdenv.cc}"
+    "--with-gcc=${stdenv.cc}/bin/cc"
     "--host=${platform}"
     "--build=${platform}"
     "--target=${platform}"
@@ -83,7 +95,7 @@ stdenv.mkDerivation {
   '';
 
   preBuild = ''
-    ulimit -s unlimited
+    ulimit -s hard
   '';
 
   doInstallCheck = true;
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/lndir-varargs.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/lndir-varargs.patch
new file mode 100644
index 000000000000..788a1ca36178
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/lndir-varargs.patch
@@ -0,0 +1,23 @@
+lndir's message functions with the variadic prototypes of X11's original.
+GHC's copy of lndir.c does not include X11's Xfuncproto.h, which defines
+NeedVarargsPrototypes for an ANSI C compiler, so msg() and quit() are defined
+in K&R style with int arguments.  clang rejects the calls that pass them
+strings ("incompatible pointer to integer conversion", an error by default
+since clang 15), and so fails the build on FreeBSD; gcc accepts them under
+-fpermissive.
+
+--- a/glafp-utils/lndir/lndir.c
++++ b/glafp-utils/lndir/lndir.c
+@@ -73,6 +73,12 @@
+ #include <sys/cygwin.h>
+ #endif
+ 
++/* As X11's Xfuncproto.h, which this copy does not include, defines it for
++   an ANSI C compiler */
++#ifndef NeedVarargsPrototypes
++#define NeedVarargsPrototypes 1
++#endif
++
+ #if NeedVarargsPrototypes
+ #include <stdarg.h>
+ #endif
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-mmap-exact-freebsd.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-mmap-exact-freebsd.patch
new file mode 100644
index 000000000000..a1d3fb51ace8
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-mmap-exact-freebsd.patch
@@ -0,0 +1,38 @@
+The heap at the address the runtime asks for on FreeBSD, which does not keep
+it as a hint.  FreeBSD moves a hint that falls where the C heap may grow, up
+to kern.maxdsiz (32 GB) above the data segment, to the end of that area and
+with ASLR to a random page above it.  HEAP_BASE from ghc-bootstrap's
+rts/patches/0003-mblock-map-window.patch, 0x500000000, lies in that area, so
+the first megablock comes back misaligned, getMBlocks falls back to an
+unhinted mmap, which lands anywhere, and the runtime stops with "lie outside
+the mblock map window".
+
+MAP_FIXED with MAP_EXCL asks for the address itself and fails rather than
+replace a mapping already there, and then the runtime asks for any address,
+as on Darwin, and stops the same way.  The stack and the shared libraries sit
+at the end of the C heap's area, which leaves the heap 12 GB from 0x500000000.
+
+--- a/ghc/rts/MBlock.c
++++ b/ghc/rts/MBlock.c
+@@ -123,6 +123,21 @@
+ 	barf("memory allocation failed (requested %d bytes)", size);
+     else
+ 	vm_protect(mach_task_self(),ret,size,FALSE,VM_PROT_READ|VM_PROT_WRITE);
++#elif freebsd_TARGET_OS
++    // FreeBSD moves a hint that falls where the C heap may grow, as
++    // HEAP_BASE does, to the end of that area and with ASLR to a random
++    // page above it, which is not megablock-aligned, so getMBlocks would
++    // fall back to an unhinted mapping outside the mblock map's window.
++    // So ask for the address itself, with MAP_EXCL so as not to replace a
++    // mapping already there, and failing that, as on Darwin above, for any
++    // address.
++    ret = (void *)-1;
++    if (addr)
++	ret = mmap(addr, size, PROT_READ | PROT_WRITE | PROT_EXEC,
++		   MAP_ANON | MAP_PRIVATE | MAP_FIXED | MAP_EXCL, -1, 0);
++    if (ret == (void *)-1)
++	ret = mmap(0, size, PROT_READ | PROT_WRITE | PROT_EXEC,
++		   MAP_ANON | MAP_PRIVATE, -1, 0);
+ #else
+     ret = mmap(addr, size, PROT_READ | PROT_WRITE | PROT_EXEC, 
+ 	       MAP_ANON | MAP_PRIVATE, -1, 0);
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
index ca0f00e84dcd..4b25ac6bf1bb 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
@@ -48,10 +48,13 @@ stdenv.mkDerivation {
     runHook postUnpack
   '';
 
-  # The heap address of the chain's runtime patches on aarch64 and riscv64 too
-  patches = lib.optional (
-    stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64
-  ) ./rts-heap-base-aarch64-riscv64.patch;
+  patches =
+    # The heap address of the chain's runtime patches on aarch64 and riscv64 too
+    lib.optional (
+      stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64
+    ) ./rts-heap-base-aarch64-riscv64.patch
+    # and the heap at that address on FreeBSD, where mmap moves the hint
+    ++ lib.optional stdenv.hostPlatform.isFreeBSD ./rts-mmap-exact-freebsd.patch;
 
   # The chain's runtime patches come first
   prePatch = ''
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
index 3c16fed58371..d5a997f181b6 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     for dir in "$compilerDir"/*/; do searchPath="$searchPath -i''${dir%/}"; done
     searchPath="$searchPath -i$compilerDir -I$compilerDir -I${tree}/ghc/includes"
 
-    ulimit -s unlimited
+    ulimit -s hard
     mhs +RTS -K32M -RTS -XCPP $cppDefines -DOMIT_NATIVE_CODEGEN $searchPath Main -oghc.comb
     python3 ${chainFiles}/stage1/comb2c.py ghc.comb ghc-data.c
 
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
index da392dbc3b6b..6ef7ae128924 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
@@ -2,7 +2,8 @@
 # compiler.
 #
 # The source is the pristine tarball, not the patched tree, plus the parsers,
-# primop tables, main/Config.hs and ghc/includes the tree regenerated.
+# primop tables, main/Config.hs and ghc/includes the tree regenerated, and
+# clang-cpp.patch, as for the tree.
 # Lexer.hs stays the shipped alex output, whose Addr# tables a native GHC reads.
 #
 # Stage 1 compiles the modules one by one in dependency order, all with
@@ -39,6 +40,7 @@ let
         tar xjf ${tree.src} -C "$out" --strip-components=1 \
           ghc-6.2.2/ghc ghc-6.2.2/mk ghc-6.2.2/libraries/base ghc-6.2.2/libraries/haskell98
         chmod -R u+w "$out"
+        patch -d "$out" -p1 < ${./clang-cpp.patch}
         compilerDir="$out/ghc/compiler"
         cp -r --no-preserve=mode ${tree.parsers}/. "$compilerDir/"
         cp ${tree.primops}/primops.txt "$compilerDir/prelude/"
@@ -91,7 +93,7 @@ let
     buildPhase = ''
       runHook preBuild
 
-      ulimit -s unlimited
+      ulimit -s hard
       # Dependency order, from the modules' imports of each other
       for file in *.hs; do
         module=''${file%.hs}
@@ -149,7 +151,7 @@ let
       buildPhase = ''
         runHook preBuild
 
-        ulimit -s unlimited
+        ulimit -s hard
         # The output directories, with the .hi-boot files beside the .hi files
         importDirs=
         for dir in $(cut -f2 ${order} | sed 's|/[^/]*$||' | sort -u); do
@@ -221,7 +223,7 @@ let
       buildPhase = ''
         runHook preBuild
 
-        ulimit -s unlimited
+        ulimit -s hard
         cflags="-std=gnu89 -O -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER -D__GLASGOW_HASKELL__=602
                 -Ighc/includes -Ighc/compiler/parser -Ighc/compiler -Ilibraries/base/include"
         mkdir obj bin
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
index 7fa6dc25d2e1..0489ff3c46be 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
@@ -19,7 +19,8 @@
 }:
 
 let
-  platform = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-linux";
+  inherit (stdenv.hostPlatform.parsed) cpu kernel;
+  platform = "${cpu.name}-unknown-${kernel.name}";
 
   src = fetchurl {
     url = "https://downloads.haskell.org/~ghc/6.2.2/ghc-6.2.2-src.tar.bz2";
@@ -90,10 +91,16 @@ let
     version = "6.2.2";
     inherit src;
 
-    # 6.2.2's configure predates AArch64 and RISC-V
-    patches = lib.optional (
+    # Haskell source that clang preprocesses as GNU cpp does.  6.2.2's
+    # configure predates AArch64 and RISC-V, and knows FreeBSD only on Alpha
+    # and i386.
+    patches = [
+      ./clang-cpp.patch
+    ]
+    ++ lib.optional (
       stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64
-    ) ./configure-aarch64-riscv64.patch;
+    ) ./configure-aarch64-riscv64.patch
+    ++ lib.optional stdenv.hostPlatform.isFreeBSD ./configure-x86_64-freebsd.patch;
 
     prePatch = ''
       appendToVar patches ${chainFiles}/patches/*.patch
@@ -114,15 +121,17 @@ let
       runHook postConfigure
     '';
 
-    # -no-pie: a PIE linked with unresolved symbols ignored has text relocations
-    # that the loader refuses
+    # -std=gnu89 for the 2004 C, as in the rest of the chain: under C99
+    # semantics the extern inline functions of Stg.h's headers, deRefStablePtr
+    # and GMP's, get external definitions that refer to the runtime and to GMP,
+    # which the generators do not link
     buildPhase = ''
       runHook preBuild
 
       for header in DerivedConstants:mkDerivedConstants NativeDefs:mkNativeHdr; do
         generator=''${header#*:}
-        cc -O2 -w -no-pie -include stdio.h -DNO_REGS -DUSE_MINIINTERPRETER -Ighc/includes \
-          -Wl,--unresolved-symbols=ignore-all "ghc/includes/$generator.c" -o "$generator"
+        cc -std=gnu89 -O2 -w -include stdio.h -DNO_REGS -DUSE_MINIINTERPRETER -Ighc/includes \
+          "ghc/includes/$generator.c" -o "$generator"
         "./$generator" > "ghc/includes/''${header%:*}.h"
         rm "$generator"
       done
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index f4ef6d77293b..d7b9e7027a09 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -10,16 +10,22 @@
 {
   lib,
   newScope,
+  applyPatches,
   fetchFromGitHub,
   microhs,
 }:
 
 lib.makeScope newScope (self: {
-  ghc-bootstrap-src = fetchFromGitHub {
-    owner = "andreabedini";
-    repo = "ghc-bootstrap";
-    rev = "436cc10129a2119a9de1389bcdbdae02fb7ed7fb";
-    hash = "sha256-F0y262lyEPmBN8Nt+6evb1SYO2ZQ+eIEndGrB2WwrRM=";
+  ghc-bootstrap-src = applyPatches {
+    name = "ghc-bootstrap-src";
+    src = fetchFromGitHub {
+      owner = "andreabedini";
+      repo = "ghc-bootstrap";
+      rev = "436cc10129a2119a9de1389bcdbdae02fb7ed7fb";
+      hash = "sha256-F0y262lyEPmBN8Nt+6evb1SYO2ZQ+eIEndGrB2WwrRM=";
+    };
+    # The C compiler by the name every stdenv has
+    patches = [ ./ghc-bootstrap-cc.patch ];
   };
 
   mhs = microhs;
@@ -35,6 +41,7 @@ lib.makeScope newScope (self: {
       "x86_64-linux"
       "aarch64-linux"
       "riscv64-linux"
+      "x86_64-freebsd"
     ];
     # Hugs does not build with musl
     badPlatforms = lib.systems.inspect.patterns.isMusl;
diff --git a/pkgs/development/compilers/ghc/bootstrap/ghc-bootstrap-cc.patch b/pkgs/development/compilers/ghc/bootstrap/ghc-bootstrap-cc.patch
new file mode 100644
index 000000000000..ed0f96db60d8
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/ghc-bootstrap-cc.patch
@@ -0,0 +1,28 @@
+Run the C compiler as cc, its traditional name, which every stdenv has,
+rather than gcc, which the FreeBSD stdenv does not have.  Stage 1 to 5
+compilers run it as their C compiler and preprocessor (cGCC in
+main/Config.hs), and base-order.py runs it to find the imports of
+libraries/base.
+
+--- a/ghc622/gen/config-hs.mk
++++ b/ghc622/gen/config-hs.mk
+@@ -20,7 +20,7 @@
+ HaveLibGmp          = YES
+ GHC_PERL            = perl
+ GHC_CP              = cp
+-WhatGccIsCalled     = gcc
++WhatGccIsCalled     = cc
+ RAWCPP_FLAGS        = -undef -traditional
+ CONTEXT_DIFF        = diff -U 1
+ DEFAULT_TMPDIR      = /tmp
+--- a/ghc622/tools/base-order.py
++++ b/ghc622/tools/base-order.py
+@@ -13,7 +13,7 @@
+ incdir = sys.argv[2]   # ghc/includes (MachDeps.h, config.h)
+ # Run cpp the way the driver does (-undef -traditional, the GHC defines), so
+ # #ifdef __HUGS__ / __NHC__ import blocks do not create false edges.
+-CPP = ["gcc", "-E", "-undef", "-traditional", "-x", "c", "-P",
++CPP = ["cc", "-E", "-undef", "-traditional", "-x", "c", "-P",
+        "-D__HASKELL1__=5", "-D__GLASGOW_HASKELL__=602", "-D__HASKELL98__",
+        "-D__CONCURRENT_HASKELL__", "-I" + os.path.join(root, "include"), "-I" + incdir, "-"]
+ dirs = ["", "Control", "Control/Concurrent", "Control/Monad", "Control/Monad/ST",
diff --git a/pkgs/development/compilers/ghc/bootstrap/gmp-t-sqrlo-scratch.patch b/pkgs/development/compilers/ghc/bootstrap/gmp-t-sqrlo-scratch.patch
new file mode 100644
index 000000000000..32952a04512b
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/gmp-t-sqrlo-scratch.patch
@@ -0,0 +1,17 @@
+Fill the guard limbs around the scratch area before the test reads them, as
+GMP 6.3.0's test does.  GMP 6.1.2's test reads them uninitialised, and clang
+optimises the comparisons of those reads so that the test fails.
+
+--- a/tests/mpn/t-sqrlo.c
++++ b/tests/mpn/t-sqrlo.c
+@@ -93,10 +93,8 @@
+       p_after = pp[n];
+ 
+       itch = mpn_sqrlo_itch (n);
+-#if 0
+       ASSERT_ALWAYS (itch <= mpn_sqrlo_itch (MAX_N));
+       mpn_random2 (scratch-1, itch+2);
+-#endif
+       s_before = scratch[-1];
+       s_after = scratch[itch];
+ 
diff --git a/pkgs/development/compilers/ghc/bootstrap/gmp.nix b/pkgs/development/compilers/ghc/bootstrap/gmp.nix
index 32a3a1d74baa..96f81889127b 100644
--- a/pkgs/development/compilers/ghc/bootstrap/gmp.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/gmp.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-h7Vl6JqaaE/k6+7duDmdziWZ+ckEmFTKjA373qDiGRI=";
   };
 
+  patches = [ ./gmp-t-sqrlo-scratch.patch ];
+
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -26,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
   # The K&R test programs of a 2016 configure fail under C23
   env.CFLAGS = "-O2 -std=gnu11";
 
+  # The build platform from Nixpkgs rather than from GMP's config.guess, which
+  # probes the build machine's CPU and on FreeBSD runs /usr/bin/uname, absent
+  # in the sandbox
+  configurePlatforms = [
+    "build"
+    "host"
+  ];
+
   configureFlags = [
     # Generic C, so the result does not depend on the build machine's CPU
     "--disable-assembly"
