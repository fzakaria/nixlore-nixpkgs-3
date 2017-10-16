From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 07:19:12 +0000
Message-ID: <30434.c336800795@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336800795
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Bazel fails to build with trying to access `/tmp`. Here is the tail of the log:
```
INFO: From Compiling src/main/cpp/blaze.cc:
<command-line>:0:0: warning: "_FORTIFY_SOURCE" redefined
<command-line>:0:0: note: this is the location of the previous definition
INFO: From JavacBootstrap src/java_tools/buildjar/java/com/google/devtools/build/buildjar/libbootstrap_JarOwner.jar [for host]:
warning: Implicitly compiled files were not subject to annotation processing.
  Use -proc:none to disable annotation processing or -implicit to specify a policy for implicit compilation.
1 warning
Target //src:bazel up-to-date:
  bazel-bin/src/bazel
INFO: Elapsed time: 101.997s, Critical Path: 92.72s
WARNING: /tmp/bazel_XdUveRNx/out/external/bazel_tools/WORKSPACE:1: Workspace name in /tmp/bazel_XdUveRNx/out/external/bazel_tools/WORKSPACE (@io_bazel) does not match the name given in the repository's definition (@bazel_tools); this will cause a build error in future versions.

Build successful! Binary is here: /tmp/nix-build-bazel-0.4.5.drv-0/output/bazel
Error: mkdir('/tmp/.bazel'):  bV
builder for ‘/nix/store/m0c7wz18nmwi9zh3zy54478l73qddv1y-bazel-0.4.5.drv’ failed with exit code 36
cannot build derivation ‘/nix/store/igx4pla9mmc5p475z65xmwz7x0nzvqy8-python3.6-tensorflow-1.3.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/73ram5ch0sp485gk6pn28wcvgg51x9zy-python3-3.6.2-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/73ram5ch0sp485gk6pn28wcvgg51x9zy-python3-3.6.2-env.drv’ failed
/usr/local/bin/nix-shell: failed to build all dependencies
```
