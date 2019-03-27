From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Wed, 27 Mar 2019 14:36:37 +0000
Message-ID: <45463.c477184736@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-477184736
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shimuuar the `NIX_ENFORCE_PURITY` settiing, as seen [here in the cc-wrapper script](../blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L84) and [here in the ld-wrapper script](../blob/master/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L24), causes non-nix paths to be filtered out from the compiler options.

The reason for enabling this is to avoid cases where Theano pulls in bits an pieces from the user's environments (e.g., different versions of libraries than Theano itself was compiled against) causing it's code generation to fail. That is, the intent was to make Theano more robust, not less, by ensuring that the code it generates is compiled in the same environment that Theano itself was compiled in.

The issue some people have run into is that the ld-wrapper fails if passed a file outside of the [acceptable paths](../blob/master/pkgs/build-support/wrapper-common/utils.bash#L61), which are

- a relative path
- an absolute path to `$NIX_STORE`
- an absolute path to `$NIX_BUILD_TOP` (set to `$HOME/.theano` by the [Theano g++ wrapper](../blob/master/pkgs/development/python-modules/Theano/default.nix#L40))

and they effectively have two NIX_BUILD_TOP locations (e.g., where Theano builds in binaries) because their home directory is hidden behind a symlink.

For example, if I understand one of the earlier posters setup correctly, they had

`/home/ilya -> /raid/data1/home/ilya`

so then both `/home/ilya/.theano` and `/raid/data1/home/ilya/.theano` are technically okay paths from a purity standpoint, but there is unfortunately no way to tell the wrapper this as nix only supports one setting for `NIX_BUILD_TOP`.

That said, I would highly recommend not using a symlink as above because it is fraught with its own issues. As a small example, you can see Theano must be inserting expanded paths `/raid/data1/home` into binaries, which means you cannot change the symlink in the future and expect things to work. It also means relative paths break in a variety of ways as `/home/ilya/..` is `/raid/data1/home` and not `/home`.

For this reason, if you want to overlay some critical part of your filesystem, I would really recommend using a bind mount (see the [mount man page](https://linux.die.net/man/8/mount)) as it is almost entirely transparent (technically I believe you can still detect it by comparing inode numbers, but that is much much less likely to trip up a program).

Anyway, hope that explains things a bit better. Thoughts?
