From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 08 Feb 2020 12:11:31 +0000
Message-ID: <78482.c583731037@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583731037
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the substitution error on my build, even though enableSharedLibraries is true by default and an -lib output is created (so I am certain I build with this option set to true). For Darwin build the replace should be a different one:
```
--replace "\''${_IMPORT_PREFIX}/lib/libLLVM.dylib" "$lib/lib/libLLVM.dylib"
```
was your lastlog-output from a no-Darwin build?
**Edit**: got that wrong, it also happens for darwin. These lines contain both matches in my build (just printed the file before substitution with `cat`):
```
# Import target "LLVM" for configuration "Release"
set_property(TARGET LLVM APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(LLVM PROPERTIES
  IMPORTED_LOCATION_RELEASE "${_IMPORT_PREFIX}/lib/libLLVM-10git.so"
  IMPORTED_SONAME_RELEASE "libLLVM-10git.so"
  )

list(APPEND _IMPORT_CHECK_TARGETS LLVM )
list(APPEND _IMPORT_CHECK_FILES_FOR_LLVM "${_IMPORT_PREFIX}/lib/libLLVM-10git.so" )
```

The `rmdir` messages are because we only move some files from the lib folder. The same is true for the other llvm-packages (starting with the now removed 3.9 in commit d2965a7d85f7ce3f5ce265ca8dc3b73feaae226f ), so I think this is not a problem.
