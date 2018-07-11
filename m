From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.trash: f68ad25a -> 0.9.1
Date: Wed, 11 Jul 2018 15:10:00 +0000
Message-ID: <43361.c404204928@nixpkgs.nixlore.dev>
In-Reply-To: <43361@nixpkgs.nixlore.dev>
References: <43361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43361#issuecomment-404204928
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand why, but without that the linker fails:
```
ld: warning: ignoring file /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/lib/crt1.10.6.o, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/lib/crt1.10.6.o
ld: warning: ignoring file /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/lib/libSystem.dylib, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/lib/libSystem.dylib
ld: warning: ignoring file /nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/resource-root/lib/darwin/libclang_rt.osx.a, missing required architecture i386 in file /nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/resource-root/lib/darwin/libclang_rt.osx.a (2 slices)
Undefined symbols for architecture i386:
  "___stack_chk_fail", referenced from:
      _main in trash-153700.o
      _listTrashContents in trash-153700.o
      _VerbosePrintf in trash-153700.o
      _promptForChar in trash-153700.o
      _Printf in HGCLIUtils-a2b4cf.o
      _PrintfErr in HGCLIUtils-a2b4cf.o
      _sizeOfDirectoryFSRef in fileSize-14a841.o
      ...
  "___stack_chk_guard", referenced from:
      _main in trash-153700.o
      _listTrashContents in trash-153700.o
      _VerbosePrintf in trash-153700.o
      _promptForChar in trash-153700.o
      _Printf in HGCLIUtils-a2b4cf.o
      _PrintfErr in HGCLIUtils-a2b4cf.o
      _sizeOfDirectoryFSRef in fileSize-14a841.o
      ...
      _main in trash-153700.o
      _listTrashContents in trash-153700.o
      _VerbosePrintf in trash-153700.o
      _promptForChar in trash-153700.o
      _Printf in HGCLIUtils-a2b4cf.o
      _PrintfErr in HGCLIUtils-a2b4cf.o
      _sizeOfDirectoryFSRef in fileSize-14a841.o
      ...
      _main in trash-153700.o
      _listTrashContents in trash-153700.o
      _VerbosePrintf in trash-153700.o
      _promptForChar in trash-153700.o
      _Printf in HGCLIUtils-a2b4cf.o
      _PrintfErr in HGCLIUtils-a2b4cf.o
      _sizeOfDirectoryFSRef in fileSize-14a841.o
      ...
  "___stdinp", referenced from:
      _promptForChar in trash-153700.o
  "___tolower", referenced from:
      _promptForChar in trash-153700.o
  "_basename", referenced from:
      _main in trash-153700.o
  "_exit", referenced from:
      _main in trash-153700.o
  "_free", referenced from:
      _promptForChar in trash-153700.o
  "_getcwd", referenced from:
      _main in trash-153700.o
  "_getline", referenced from:
      _promptForChar in trash-153700.o
  "_getopt$UNIX2003", referenced from:
      _main in trash-153700.o
  "_getuid", referenced from:
      _main in trash-153700.o
  "_memcpy", referenced from:
      _main in trash-153700.o
      _sizeOfFolder in fileSize-14a841.o
  "_optind", referenced from:
      _main in trash-153700.o
  "_printf", referenced from:
      _promptForChar in trash-153700.o
  "_putchar", referenced from:
      _promptForChar in trash-153700.o
  "_strchr", referenced from:
      _promptForChar in trash-153700.o
  "_strlen", referenced from:
      _promptForChar in trash-153700.o
  "start", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture i386
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```
