From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Fri, 26 Aug 2016 07:11:18 +0000
Message-ID: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

LLVM 3.9 should be released within the next few days, so I've begun packaging the release candidate.  I'd like to switch mesa to the new LLVM version soon in order to support the AMD Polaris graphics card, see #17991.  This PR only adds the new LLVM version, but does not change any existing dependencies.

Status: everything builds and seems to work just fine.

Changes from 3.8:
- I disabled the compiler-rt tests in llvm, these require clang source code.
- I adapted the purity patch for clang, there was some refactoring in `Driver/Tools.cpp`.

lldb requires even more build system patches now than before, ~~and I still get the following build error~~ (I have fixed this now):

```
[100%] Linking CXX executable ../../bin/lldb-server
../../lib/liblldbSymbol.a(ClangASTContext.cpp.o):(.data.rel.ro._ZTI22NullDiagnosticConsumer[_ZTI22NullDiagnosticConsumer]+0x10): undefined reference to `typeinfo for clang::DiagnosticConsumer'
../../lib/liblldbSymbol.a(ClangASTImporter.cpp.o):(.data.rel.ro._ZTIN12lldb_private16ClangASTImporter6MinionE[_ZTIN12lldb_private16ClangASTImporter6MinionE]+0x10): undefined reference to `typeinfo for clang::ASTImporter'
../../lib/liblldbPluginExpressionParserClang.a(ClangModulesDeclVendor.cpp.o):(.data.rel.ro._ZTIN12_GLOBAL__N_125StoringDiagnosticConsumerE+0x10): undefined reference to `typeinfo for clang::DiagnosticConsumer'
../../lib/liblldbPluginExpressionParserClang.a(ASTResultSynthesizer.cpp.o):(.data.rel.ro._ZTIN12lldb_private20ASTResultSynthesizerE[_ZTIN12lldb_private20ASTResultSynthesizerE]+0x10): undefined reference to `typeinfo for clang::SemaConsumer'
../../lib/liblldbPluginExpressionParserClang.a(ASTStructExtractor.cpp.o):(.data.rel.ro._ZTIN12lldb_private18ASTStructExtractorE[_ZTIN12lldb_private18ASTStructExtractorE]+0x10): undefined reference to `typeinfo for clang::SemaConsumer'
../../lib/liblldbPluginExpressionParserClang.a(ClangExpressionParser.cpp.o):(.data.rel.ro._ZTIN12lldb_private21ClangExpressionParser25LLDBPreprocessorCallbacksE[_ZTIN12lldb_private21ClangExpressionParser25LLDBPreprocessorCallbacksE]+0x10): undefined reference to `typeinfo for clang::PPCallbacks'
../../lib/liblldbPluginExpressionParserClang.a(ClangExpressionParser.cpp.o):(.data.rel.ro._ZTI29ClangDiagnosticManagerAdapter[_ZTI29ClangDiagnosticManagerAdapter]+0x10): undefined reference to `typeinfo for clang::DiagnosticConsumer'
../../lib/liblldbPluginExpressionParserClang.a(ClangExpressionParser.cpp.o):(.data.rel.ro._ZTIZN12lldb_private21ClangExpressionParser17RewriteExpressionERNS_17DiagnosticManagerEE16RewritesReceiver+0x10): undefined reference to `typeinfo for clang::edit::EditsReceiver'
../../lib/liblldbSymbol.a(ClangExternalASTSourceCommon.cpp.o):(.data.rel.ro._ZTIN12lldb_private28ClangExternalASTSourceCommonE[_ZTIN12lldb_private28ClangExternalASTSourceCommonE]+0x10): undefined reference to `typeinfo for clang::ExternalASTSource'
collect2: error: ld returned 1 exit status
make[3]: *** [tools/lldb-server/CMakeFiles/lldb-server.dir/build.make:543: bin/lldb-server-3.9.0] Error 1
make[2]: *** [CMakeFiles/Makefile2:6280: tools/lldb-server/CMakeFiles/lldb-server.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:6292: tools/lldb-server/CMakeFiles/lldb-server.dir/rule] Error 2
make: *** [Makefile:1371: lldb-server] Error 2
```

~~Does anybody have ideas for lldb?~~  Can anybody test this on Darwin?

cc maintainers @lovek323 @7c6f434c @viric @vlstill 
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18007
base-commit: 5f6d842ab13290b4c2b8a1fb1bf433b32409d161
