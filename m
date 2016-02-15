From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Mon, 15 Feb 2016 13:58:12 +0000
Message-ID: <12330.c184218195@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-184218195
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, as far as I can see it seems that YCM/ycmd is a total mess of a package.
They keep strongly suggesting to use bundled dependencies instead of system ones (at least for some of their dependencies with C/C++ APIs), which goes against Linux distros' practices.

But worst of all, they run bare `cargo build --release` as part of their build process:
https://github.com/Valloric/ycmd/blob/d0932eb1895644e982d3a1daf210c09ca479a620/build.py#L309

`cargo build` downloads dependencies as a side effect, which will not work with Nix (or any other sane package manager), because Nix does not allow downloading artifacts during the build phase.

So at the very least you have to make sure that line of code never gets executed.

Now to build `racerd`, you should probably add it as a new package in nixpkgs.
It should be built with nixpkgs' `buildRustPackage` function, which takes care of downloading dependencies separately from `cargo build` and later tricking `cargo build` to use the downloaded dependencies.

See for example how `rustfmt` is packaged in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/rustfmt/default.nix

Then you should make sure YCM uses the Nix-built `racerd` binary.
One option would be to add the following lines (or something similar) at the beginning of YCM's build phase:

``` Nix
  mkdir -p third_party/ycmd/third_party/racerd/target/release
  ln -s ${racerd}/bin/racerd  third_party/ycmd/third_party/racerd/target/release/racerd
```

Then remove `--racer-completer` option when calling `build.py`, so that YCM/ycmd doesn't try to build the bundled copy of `racerd`.
Furthermore, you should remove `cargo` and `rustc` from `propagatedBuildInputs`.
Also, remove `rustStable` at the beginning of the file and instead add `racerd`.

I haven't actually tried to see if the above works, but I think it should, with perhaps some additional fixes.
I'm especially not sure how `ycmd` is supposed to activate the racer plugin at runtime, or where it expects to find the `racerd` binary.
