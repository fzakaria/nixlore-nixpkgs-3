From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 06 Sep 2019 11:55:50 +0000
Message-ID: <55848.c528825343@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-528825343
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering oh, you are right, stupid me.
```
$ sudo nix-channel --update nixpkgs
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(tscholak): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
 - channels(root): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

$ nix-build '<nixpkgs>' -A haskellPackages.text-format --check
...
installing
Installing library in /nix/store/1axayc02aym0m7lph2j96vmhvzg8dbmk-text-format-0.3.2/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5/text-format-0.3.2-3jozefXllK5KFJeZxJsPML
post-installation fixup
strip is /nix/store/jkwas56y5bpns1zmzr9mdcgqv9x9b5rx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1axayc02aym0m7lph2j96vmhvzg8dbmk-text-format-0.3.2/lib
patching script interpreter paths in /nix/store/1axayc02aym0m7lph2j96vmhvzg8dbmk-text-format-0.3.2
strip is /nix/store/jkwas56y5bpns1zmzr9mdcgqv9x9b5rx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0s8z7pqcvp33sc7560567l4jjpbm97rk-text-format-0.3.2-doc
warning: rewriting hashes in '/nix/store/gn727nbqiv3dszk929zlcqmvinrkgndk-text-format-0.3.2-doc'; cross fingers
warning: rewriting hashes in '/nix/store/60xj8p1qdcdlvs3khdvjg90rhnh275hv-text-format-0.3.2'; cross fingers
error: derivation '/nix/store/z6yf2bk00r9a096rfr5b0m8gk6ya0cfi-text-format-0.3.2.drv' may not be deterministic: output '/nix/store/60xj8p1qdcdlvs3khdvjg90rhnh275hv-text-format-0.3.2' differs
```
a little hiccup at the end, but the GHC bug is gone. cool.
