From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rust 1.36
Date: Wed, 10 Jul 2019 17:28:01 +0000
Message-ID: <64414.c510154761@nixpkgs.nixlore.dev>
In-Reply-To: <64414@nixpkgs.nixlore.dev>
References: <64414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64414#issuecomment-510154761
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested `nix-review pr -p fd 64414` on macOS (10.13.6) and it failed to build `libuv`. If someone can point out how to fix that I can then test this PR :)

Full log
```console
$ git fetch --force https://github.com/NixOS/nixpkgs staging:refs/nix-review/0 pull/64414/head:refs/nix-review/1
$ git worktree add /Users/pascal/.cache/nix-review/pr-64414-1/nixpkgs da96a4119feeaaa4df32788aa28422a5703743b4
Preparing worktree (detached HEAD da96a4119fe)
Checking out files: 100% (19235/19235), done.
HEAD is now at da96a4119fe Merge staging-next into staging
$ git merge --no-commit 33723434a888b7b9ce5a9b35dba2e77baf254109
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /Users/pascal/.cache/nix-review/pr-64414-1/build.nix
builder for '/nix/store/ixi45fzrk8f88645m7yljbb7c2lii3z2-libuv-1.30.0.drv' failed with exit code 77; last 10 log lines:
  checking for gawk... gawk
  checking whether make sets $(MAKE)... yes
  checking whether make supports nested variables... yes
  checking build system type... x86_64-apple-darwin17.7.0
  checking host system type... x86_64-apple-darwin17.7.0
  checking for gcc... clang
  checking whether the C compiler works... no
  configure: error: in `/private/var/folders/n3/dkk459k908lcmkzwcmq0tcv00000gn/T/nix-build-libuv-1.30.0.drv-0/source':
  configure: error: C compiler cannot create executables
  See `config.log' for more details
cannot build derivation '/nix/store/9v6j83km7iqi987br54pxa24a6d5wdz9-cmake-3.14.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b6gp4m0j7dv8zaxjlj8kipaq23yb93s5-libc++abi-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5k38981vns104fnwc57zqc5yrgqql83w-libgit2-0.27.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a552wcvz3xnzb5j78hn27f8m7s54grcs-llvm-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7pg9g8zq8s3jjibzwnc4lb67y42hgznm-clang-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fs82ncia8zqzf1lb6r8qdm4hrpjpywbq-compiler-rt-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ylpklhqdwa2c5pb47aa6p7k6zn1r9c32-libc++-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2fpvx6nx5knzfpw6j2ik9a6x20xv0z90-clang-wrapper-5.0.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l8s5vj5r8yakn72dbyfp0bwq4hpvlqbi-stdenv-darwin.drv': 1 dependencies couldn't be built
builder for '/nix/store/32021z2hayx9hfk6ghw34s1j3kbn53dw-git-2.22.0.drv' failed with exit code 2; last 10 log lines:
                   ^const char      *inet_ntop(int, const void *, char *, socklen_t);

                   ^
  1 warning and 1 error generated.
  make: *** [Makefile:2375: fuzz-commit-graph.o] Error 1
  make: *** Waiting for unfinished jobs....
  1 warning and 1 error generated.
  1 warning and 1 error generated.
  make: *** [Makefile:2375: fuzz-pack-idx.o] Error 1
  make: *** [Makefile:2375: fuzz-pack-headers.o] Error 1
cannot build derivation '/nix/store/vp2ykh5vbrwa6asj15fhnhzdm6d0njrr-rustc-1.36.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hjx6d1hplsj7pvzzs5si9p8vj1iw67gr-cargo-1.36.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gs7kwwl9d7j2gv71vvzil3wgarfhrbkm-fd-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ha06df49zgzg20zd10m91cs8611z33d2-env.drv': 1 dependencies couldn't be built
[0 built (2 failed)]
error: build of '/nix/store/ha06df49zgzg20zd10m91cs8611z33d2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64414
1 package failed to build:
fd

[0.0 MiB DL]
error: build log of '/nix/store/gs7kwwl9d7j2gv71vvzil3wgarfhrbkm-fd-7.3.0.drv' is not available
No packages were successfully build, skip nix-shell
$ git worktree prune
```
