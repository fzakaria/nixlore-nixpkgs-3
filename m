From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support Bazel on macOS
Date: Sun, 26 Nov 2017 17:58:50 +0000
Message-ID: <32080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32080
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle it should be possible to build Bazel from source on macOS. Bazel itself is quite a mess to patch, since `xcrun` is sometimes invoked from the PATH, sometimes absolutely from `/usr/bin`, and sometimes via an `xcrunwrapper.sh` script.

What has me stumped is that Bazel grabs a bunch of dependencies whose build systems also rely on `xcrun`, particularly protobuf and grpc. Many of the calls don't straightforwardly do something like `/usr/bin/xcrun clang ...`, but instead query various SDK locations and feed them into further wrapper scripts. Unfortunately the only success I've had has been allowing these build systems access to `/usr/bin/xcrun`. For my use case an impure-but-working Bazel derivation on Darwin is better than no working Bazel derivation on Darwin, especially considering that the impurity is confined to Xcode's CLT and libraries. From what I understand there are two reasonable paths forward.

- Accept this impurity on Darwin, but do so in a principled way. Surely there's some existing idiomatic way of doing this. I've seen mention of a "pure Darwin stdenv" and an "impure Darwin stdenv" in discussions elsewhere, but I can't seem to find any documentation on these.

- Build some heavyweight hacks into the Bazel build system. This might be something like inserting extra machinery to patch the external dependencies that Bazel grabs, or perhaps writing a fake `xcrun` command. I think this would involve a lot of work for questionable benefit; because of Xcode it seems that larger degree of impurity tends to be acceptable when it comes to Darwin in Nixpkgs at large.

@copumpkin and @abbradar, I'm curious about your thoughts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32080
