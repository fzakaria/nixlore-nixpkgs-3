From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 12 Jul 2019 03:37:29 +0000
Message-ID: <64319.c510732400@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-510732400
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a workaround to fix the build. Add following to the cling derivation:
```
    preConfigure = ''
      cat >>CMakeLists.txt <<EOF
cmake_policy(SET CMP0079 NEW)
set(_CLANG_LIBS
  clangASTMatchers
  clangFrontendTool
  clangARCMigrate
  clangStaticAnalyzerFrontend
  clangStaticAnalyzerCheckers
  clangASTMatchers
  clangStaticAnalyzerCore
  clangCodeGen
  clangRewriteFrontend
  clangFrontend
  clangDriver
  clangSerialization
  clangRewrite
  clangParse
  clangSema
  clangAnalysis
  clangEdit
  clangAST
  clangLex
  clangBasic
  )
target_link_libraries(cling \''${_CLANG_LIBS})
target_link_libraries(cling-demo \''${_CLANG_LIBS})
target_link_libraries(libclingJupyter PUBLIC \''${_CLANG_LIBS})
target_link_libraries(libcling PUBLIC \''${_CLANG_LIBS})
EOF
    '';
```
This library list is obtained from the in-tree build of cling.
