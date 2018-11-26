From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 13:07:58 +0000
Message-ID: <51027.c441632673@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441632673
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for the review. I've made some attempts at fixing the darwin build but failed so far. 

So it looks like a linker issue:

```
[ 62%] Linking CXX shared library ../../lib/libopencv_videoio.dylib
Undefined symbols for architecture x86_64:
  "_OBJC_CLASS_$_NSData", referenced from:
      objc-class-ref in cap_avfoundation_mac.mm.o
  "_OBJC_CLASS_$_NSDate", referenced from:
      objc-class-ref in cap_avfoundation_mac.mm.o
  "_OBJC_CLASS_$_NSDictionary", referenced from:
      objc-class-ref in cap_avfoundation_mac.mm.o
  "_OBJC_CLASS_$_NSURL", referenced from:
      objc-class-ref in cap_avfoundation_mac.mm.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [modules/videoio/CMakeFiles/opencv_videoio.dir/build.make:193: lib/libopencv_videoio.4.0.0.dylib] Error 1
```

Apparently [`NSData` is part of the Foundation framework](https://developer.apple.com/documentation/foundation/nsdata). I don't see `-framework foundation` anywhere in the opencv sources so I tried adding it to the makefile of the failing videoio module [here](https://github.com/opencv/opencv/blob/4.0.0/modules/videoio/CMakeLists.txt#L16). I also added `foundation` to the dependencies of `4.0.0.nix`. Unfortunately that didn't fix the problem.

Instead of disabling darwin support I could try just disabling the `videoio` module on darwin.
