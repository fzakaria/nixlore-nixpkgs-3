From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Tue, 12 Mar 2019 21:08:02 +0000
Message-ID: <57120.c472181661@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-472181661
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Installing clang takes a couple of minutes on my machine. It's a Mac Mini with HDD and just 4GB so I am used to it but that was really too long.
The process needed nearly 1GB of memory before it terminated with the following output.
```
nix-env -i clang
warning: there are multiple derivations named 'clang-5.0.2'; using the first one
installing 'clang-5.0.2'
```
2) Couple of outputs:
```
$ which clang
/Users/thomad/.nix-profile/bin/clang
$ clang -v test.c -o test
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-apple-darwin18.2.0
Thread model: posix
InstalledDir: /Users/thomad/.nix-profile/bin
 "/nix/store/ap8srzgnkxcbq0zmsxkiazd7z1zaljb4-clang-5.0.2/bin/clang-5.0" -cc1 -triple x86_64-apple-macosx10.14.0 -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -discard-value-names -main-file-name test.c -mrelocation-model pic -pic-level 2 -mthread-model posix -mdisable-fp-elim -masm-verbose -munwind-tables -target-cpu penryn -target-linker-version 274.2 -v -dwarf-column-info -debugger-tuning=lldb -nostdsysteminc -resource-dir /nix/store/ap8srzgnkxcbq0zmsxkiazd7z1zaljb4-clang-5.0.2/lib/clang/5.0.2 -fdebug-compilation-dir /tmp -ferror-limit 19 -fmessage-length 80 -stack-protector 1 -fblocks -fobjc-runtime=macosx-10.14.0 -fencode-extended-block-signature -fmax-type-align=16 -fdiagnostics-show-option -fcolor-diagnostics -o /var/folders/wq/m1dnr42s42n5msqk2v8l0lfc0000gn/T/test-4d0a98.o -x c test.c
clang -cc1 version 5.0.2 based upon LLVM 5.0.2 default target x86_64-apple-darwin18.2.0
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/ap8srzgnkxcbq0zmsxkiazd7z1zaljb4-clang-5.0.2/lib/clang/5.0.2/include
End of search list.
 "/usr/bin/ld" -demangle -lto_library /nix/store/ap8srzgnkxcbq0zmsxkiazd7z1zaljb4-clang-5.0.2/lib/libLTO.dylib -no_deduplicate -dynamic -arch x86_64 -macosx_version_min 10.14.0 -o test /var/folders/wq/m1dnr42s42n5msqk2v8l0lfc0000gn/T/test-4d0a98.o -lSystem
$ echo $PATH 
/Users/thomad/.nix-profile/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin
```
