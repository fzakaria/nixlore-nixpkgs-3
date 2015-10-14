From: "xor-xor" <xor-xor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: build fails for apple core services framework
Date: Wed, 14 Oct 2015 13:43:47 +0000
Message-ID: <9002.c148053489@nixpkgs.nixlore.dev>
In-Reply-To: <9002@nixpkgs.nixlore.dev>
References: <9002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9002#issuecomment-148053489
X-GitHub-Login: xor-xor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I had the same version of `Xcode` and `gcc`, but `gcc --version` gave me a somewhat different result when it comes to the `--with-gxx-include-dir` flag:

```
Configured with: --prefix=/Applications/Xcode.app/Contents/Developer/usr --with-gxx-include-dir=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/c++/4.2.1
Apple LLVM version 6.0 (clang-600.0.57) (based on LLVM 3.5svn)
Target: x86_64-apple-darwin13.4.0
Thread model: posix
```

After reinstalling Command Line Tools with `xcode-select --install` I got it exactly the same as in your output and now problem with `CFAttributedString.h` is gone. Thanks!

I've got another problem, this time with `sysctl` (reported already as #9437), but that's a different story.
