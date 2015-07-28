From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bazel package
Date: Tue, 28 Jul 2015 07:49:08 +0000
Message-ID: <9008.c125487359@nixpkgs.nixlore.dev>
In-Reply-To: <9008@nixpkgs.nixlore.dev>
References: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125487359
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the commit with an extra piece which removes setting of JAVA_HOME.  As I documented in the commit message:

Setting JAVA_HOME to ${jdk} broke bazel when used with openjdk, with the
message:

```
Problem with java installation: couldn't find/access rt.jar in /nix/store/z9vc0vzyzhnpl5l5inmqdnvdnbxmmmg7-openjdk-8u60b24
```

This is because if you set JAVA_HOME, bazel will look for rt.jar in
$JAVA_HOME/lib and $JAVA_HOME/jre/lib, but the nixpkgs openjdk
distribution puts rt.jar in ${jdk}/lib/openjdk/jre/lib for some reason.

If you leave JAVA_HOME unset, bazel will instead look for rt.jar
relative to where it finds javac, after resolving all symlinks.  This
strategy works for both oraclejdk and openjdk within nixpkgs.  So the
way to make bazel work with both oraclejdk and openjdk is to just remove
the wrapProgram invocation which sets JAVA_HOME.

https://github.com/google/bazel/blob/981b7bc1ce793a484f9a39178d57f9e24bfc487a/src/main/cpp/blaze_util_linux.cc#L143-L161
