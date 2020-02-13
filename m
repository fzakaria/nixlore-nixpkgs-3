From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Thu, 13 Feb 2020 12:51:00 +0000
Message-ID: <78482.c585739815@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-585739815
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif I added a PR to apply all changes since copying the llvmPackages_9, if it compiles on your machine just squash them in.
Regarding the commit message, maybe add that manpages for lldb are now build into a separate package. Also I don't know which tweaks are backportable, so I will just trust you on that point :)

I don't get the substituteStream-Warning and have no idea what the cause is. Did you look at the file before substitution? The lines that match in my build are:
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

I did run nix-review on this and it  builds fine (except tiledb, which seems to be broken but we didn't touch it, see #80018). I also compiled another program using it (tried chromium before and it worked, but I don't want to compile for so long again for the minor changes afterwards).
