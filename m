From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 06:14:22 +0000
Message-ID: <43018.c403192120@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403192120
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it, the state survives between one build and the next in the `/private/var/tmp/_bazel_nixbld*` directories, which are the `user_output_root` directories, which default to a subdirectory of the home directory on Linux, and a subdirectory of `/var/tmp` on macOS. The reason it worked on Linux but not macOS is that we made sure the state didn't survive the build by exporting `HOME` to point to `NIX_BUILD_TOP`, so that bazel would use a `user_output_root` directory under it. I added `--user_output_root` which is more explicit and works for Darwin. For some reason setting `HOME` is still necessary on Linux, possibly because it's a single user installation? Having both seems to cover all cases and have no issues. I have verified this by building the derivation and looking for `/var/tmp/_bazel_nixbld*` on macOS (multi user installation) and `~/.cache/bazel` on Ubuntu (single user installation).

https://github.com/bazelbuild/bazel/blob/f19d2c102730df663cfc8aa58655dadbdaf8062d/src/main/cpp/blaze_util_linux.cc#L47

https://github.com/bazelbuild/bazel/blob/f19d2c102730df663cfc8aa58655dadbdaf8062d/src/main/cpp/blaze_util_darwin.cc#L95
