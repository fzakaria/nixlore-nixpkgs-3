From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Mon, 23 Mar 2020 07:42:23 +0000
Message-ID: <82939.c602434352@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-602434352
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again! Using master branch for liblinphone resulted in a chain reaction that I needed to use the master branch for four other linphone-related packages, but then I got past those errors I had. Yey!

Now I'm just wondering if it's ok to use unstable versions for all these packages (linphone, liblinphone, belr, belle-sip, mediastreamer and ortp) in nixpkgs. It seems to me like the easiest route now. So I guess that's ok. (I'll clean the fixup and squash commits before this is merged.)

Now the build process has some problems with Minizip:

```
Scanning dependencies of target linphone-qt
make[2]: *** No rule to make target 'minizip_OUTPUT/nix/store/v5njiq0qmjs1l6npv72cw2rbnxasrkd2-linphone-desktop-unstable-2020-03-06/lib/libminizip.so', needed by 'linphone'.  Stop.
```

That's looks really weird.. I don't even understand why it tries to make minizip because before these lines it has said that minizip found.

Well, if I remove this line from the cmake file, the build process doesn't stop here anymore: https://gitlab.linphone.org/BC/public/linphone-desktop/blob/master/CMakeLists.txt#L520


But then it fails at the very final steps when inking of Minizip to Linphone executable:
```
[100%] Linking CXX executable linphone
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: CMakeFiles/app-library.dir/src/components/file/FileExtractor.cpp.o: in function `FileExtractor::~FileExtractor()':
/build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:41: undefined reference to `mz_stream_bzip_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:42: undefined reference to `mz_stream_bzip_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:46: undefined reference to `mz_stream_posix_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:47: undefined reference to `mz_stream_posix_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: CMakeFiles/app-library.dir/src/components/file/FileExtractor.cpp.o: in function `FileExtractor::clean()':
/build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:41: undefined reference to `mz_stream_bzip_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:42: undefined reference to `mz_stream_bzip_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:46: undefined reference to `mz_stream_posix_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:47: undefined reference to `mz_stream_posix_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: CMakeFiles/app-library.dir/src/components/file/FileExtractor.cpp.o: in function `FileExtractor::extract()':
/build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:41: undefined reference to `mz_stream_bzip_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:42: undefined reference to `mz_stream_bzip_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:46: undefined reference to `mz_stream_posix_close'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:47: undefined reference to `mz_stream_posix_delete'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:60: undefined reference to `mz_stream_posix_create'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:65: undefined reference to `mz_stream_posix_open'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:69: undefined reference to `mz_stream_bzip_create'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:72: undefined reference to `mz_stream_bzip_open'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:76: undefined reference to `mz_stream_set_base'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: CMakeFiles/app-library.dir/src/components/file/FileExtractor.cpp.o: in function `FileExtractor::handleExtraction()':
/build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:256: undefined reference to `mz_stream_bzip_read'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /build/linphone-desktop-971997e162558d37051f89c9c34bbc240135f704/src/components/file/FileExtractor.cpp:263: undefined reference to `mz_stream_bzip_get_prop_int64'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/linphone-qt.dir/build.make:239: linphone] Error 1
make[1]: *** [CMakeFiles/Makefile2:174: CMakeFiles/linphone-qt.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/bzc0afjh58p6miswyfzms0yk41b79id8-linphone-desktop-unstable-2020-03-06.drv' failed with exit code 2
```

I'm not quite sure why this happens because I have Minizip in `buildInputs`. I also checked with `nm -D` that this shared library contains (at least some of) these references the error message complains about. I tried giving CMake flags `-DMINIZIP_LIBRARIES=${minizip2}/lib/libminizip.so` or `-DMINIZIP_LIBRARIES=${minizip2}/lib` but it didn't help (not sure if it should be even needed to pass such a flag).

One option could be to let linphone build its own minizip. Hmm..
