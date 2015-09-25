From: "itkovian" <itkovian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Fri, 25 Sep 2015 21:33:16 +0000
Message-ID: <9809.c143359420@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-143359420
X-GitHub-Login: itkovian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot get it to work. Restarted over, from master, with the changes mentioned above.

Ran `nix-build pkgs/top-level/all-packages.nix -K -A bzip2`
```
<snip>
clang -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64  -L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/usr/lib -L/usr/lib -F/Library/Frameworks -F/System/Library/Frameworks -o bzip2 bzip2.o -L. -lbz2
ld: library not found for -lSystem
```
Running from the build dir that's kept yields (adding -v):
```
Apple LLVM version 6.0 (clang-600.0.57) (based on LLVM 3.5svn)
Target: x86_64-apple-darwin15.0.0
Thread model: posix
 "/nix/store/0ygdzy2h6vvd81kxiqll678lbg9bl30a-CLTools_Executables_OSX109/Library/Developer/CommandLineTools/usr/bin/ld" -demangle -dynamic -arch x86_64 -macosx_version_min 10.7.0 -syslibroot /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk -o bzip2 -lcrt1.10.6.o -L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/usr/lib -L/usr/lib -L. bzip2.o -lbz2 -lSystem /nix/store/0ygdzy2h6vvd81kxiqll678lbg9bl30a-CLTools_Executables_OSX109/Library/Developer/CommandLineTools/usr/bin/../lib/clang/6.0/lib/darwin/libclang_rt.osx.a -F/Library/Frameworks -F/System/Library/Frameworks
ld: library not found for -lSystem
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
Removing the syslibroot option finally makes it build.
```
/nix/store/0ygdzy2h6vvd81kxiqll678lbg9bl30a-CLTools_Executables_OSX109/Library/Developer/CommandLineTools/usr/bin/ld -demangle -dynamic -arch x86_64 -macosx_version_min 10.7.0 -o bzip2 -lcrt1.10.6.o -L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/usr/lib -L/usr/lib -L. bzip2.o -lbz2 -lSystem /nix/store/0ygdzy2h6vvd81kxiqll678lbg9bl30a-CLTools_Executables_OSX109/Library/Developer/CommandLineTools/usr/bin/../lib/clang/6.0/lib/darwin/libclang_rt.osx.a -F/Library/Frameworks -F/System/Library/Frameworks
```
At this point I've not really an idea how to remove that when building the stdenv. When syslibroot is defined, it's prepended to the other search dirs, so it can only find the .tbd files and not the actual .dylib files.
