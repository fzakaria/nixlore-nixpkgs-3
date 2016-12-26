From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 26 Dec 2016 20:46:18 +0000
Message-ID: <20579.c269240745@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-269240745
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know very little about `bazel`, but I think the `chroot` approach is not the right approach.

It seems that `bazel` *does* have support for specifying where to look for the compiler and other tools. This can normally be configured by adding an appropriate entry in CROSSTOOL. Here is some information on using your own custom toolchain:

https://github.com/bazelbuild/bazel/wiki/Building-with-a-custom-toolchain

So, I am thinking that instead of trying to make darwn/nix look like FHS we instead want to tell bazel what our custom toolchain looks like.

Now, the bazel bootstrapping process does not use the [CROSSTOOL](https://github.com/stepcut/bazel-0.4.3/blob/master/tools/cpp/CROSSTOOL) that you can find in the source. Instead it uses the one created on the fly in `cc_configure.bzl`:

https://github.com/stepcut/bazel-0.4.3/blob/master/tools/cpp/cc_configure.bzl#L192

As an experiment, I hacked my local copy of `bazel-0.4.3-dist` and added in the local paths that are currently correct for my system:

https://github.com/stepcut/bazel-0.4.3/commit/50b06fb44bbb7f2468f9da5b77ced280b82fb897

And it built! Though when I try to run I get an error. Here is the full set of steps. 

First I downloaded and unpacked [bazel-0.4.3-dist.zip](https://github.com/bazelbuild/bazel/releases/download/0.4.3/bazel-0.4.3-dist.zip).

Then I entered a `nix-shell`:
```
 $ nix-shell -p clang openjdk8 darwin.apple_sdk.frameworks.CoreServices
```

Then I ran `env | grep NIX_` to get a list of the extra compiler/linker flags I might need. The values for `NIX_CFLAGS_COMPILE`, `NIX_CXXSTDLIB_COMPILE`, `NIX_LDFLAGS`, etc.

Then I hacked up `cc_configure.bzl` so that the builds using those extra flags.

Then I just run `./compile.sh` and it produces an executable! 

Unfortunately, when I run the executable I get the following error:

```
$ ./output/bazel 
dyld: Symbol not found: _kCFURLIsExcludedFromBackupKey
  Referenced from: /Users/stepcut/projects/bazel-0.4.3/./output/bazel
  Expected in: flat namespace
 in /Users/stepcut/projects/bazel-0.4.3/./output/bazel
Trace/BPT trap: 5
```

I assume this is due to some bit of arcane OS X linking that I don't understand. But is hopefully easy to fix.

There are at least two remaining challenges.

 1. how to I fix that runtime dynamic linking error

 2. how do we patch `cc_configure.bzl` at build time to add the extra flags. That is trickier than just adding a static patch in the `.nix` file since the paths have nix hashes in them.

Another challenge is that you can't just plop the `NIX_CFLAGS_COMPILE` value directly into the `cc_configure.bzl` file. You need to actually break all the separate arguments up into separate arguments.

Thoughts? All I really want is to be able to install `tensorflow` on darwin (and linux-armv7).
