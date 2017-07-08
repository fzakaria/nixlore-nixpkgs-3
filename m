From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sat, 08 Jul 2017 09:47:33 +0000
Message-ID: <27196.c313846023@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-313846023
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About 200 failures, most due to dependencies. Most common cause for failures is 2)

1)  http://hydra.nixos.org/build/55834658/nixlog/1
```
oving /nix/store/z16da3s1gzygka1hwj3f79b2n0yk12x2-git-annex-6.20170520/share/doc to /nix/store/hqfc9sfn0hkz2lkvryqmcxfxj672jbs8-git-annex-6.20170520-doc/share/doc
rmdir: failed to remove '/nix/store/z16da3s1gzygka1hwj3f79b2n0yk12x2-git-annex-6.20170520/share': Directory not empty
Moving /nix/store/z16da3s1gzygka1hwj3f79b2n0yk12x2-git-annex-6.20170520/share/man to /nix/store/hqfc9sfn0hkz2lkvryqmcxfxj672jbs8-git-annex-6.20170520-doc/share/man
rmdir: failed to remove '/nix/store/z16da3s1gzygka1hwj3f79b2n0yk12x2-git-annex-6.20170520/share': Directory not empty
```
2) http://hydra.nixos.org/build/55833992/nixlog/1 http://hydra.nixos.org/build/55834715
```
builder for ‘/nix/store/pl7xz30jgqizx2716bvv1q9ywkbgxjvx-a50-0.5.drv’ failed to produce output path ‘/nix/store/n1gga3jvsn6mz0m870l4fjhg5xfvmmxa-a50-0.5-doc’
```
3) https://nix-cache.s3.amazonaws.com/log/cfaba0ilm8jmr81hzixgvncc28x1w05m-ghc-mod-5.7.0.0.drv
```
make: option requires an argument -- 'C'
Usage: make [options] [target] ...
Options:
  -b, -m                      Ignored for compatibility.
  -B, --always-make           Unconditionally make all targets.
  -C DIRECTORY, --directory=DIRECTORY
                              Change to DIRECTORY before doing anything.
  -d                          Print lots of debugging information.
  --debug[=FLAGS]             Print various types of debugging information.
  -e, --environment-overrides
                              Environment variables override makefiles.
  --eval=STRING               Evaluate STRING as a makefile statement.
  -f FILE, --file=FILE, --makefile=FILE
                              Read FILE as a makefile.
  -h, --help                  Print this message and exit.
  -i, --ignore-errors         Ignore errors from recipes.
  -I DIRECTORY, --include-dir=DIRECTORY
                              Search DIRECTORY for included makefiles.
  -j [N], --jobs[=N]          Allow N jobs at once; infinite jobs with no arg.
  -k, --keep-going            Keep going when some targets can't be made.
  -l [N], --load-average[=N], --max-load[=N]
                              Don't start multiple jobs unless load is below N.
  -L, --check-symlink-times   Use the latest mtime between symlinks and target.
  -n, --just-print, --dry-run, --recon
                              Don't actually run any recipe; just print them.
  -o FILE, --old-file=FILE, --assume-old=FILE
                              Consider FILE to be very old and don't remake it.
  -O[TYPE], --output-sync[=TYPE]
                              Synchronize output of parallel jobs by TYPE.
  -p, --print-data-base       Print make's internal database.
  -q, --question              Run no recipe; exit status says if up to date.
  -r, --no-builtin-rules      Disable the built-in implicit rules.
  -R, --no-builtin-variables  Disable the built-in variable settings.
  -s, --silent, --quiet       Don't echo recipes.
  -S, --no-keep-going, --stop
                              Turns off -k.
  -t, --touch                 Touch targets instead of remaking them.
  --trace                     Print tracing information.
  -v, --version               Print the version number of make and exit.
  -w, --print-directory       Print the current directory.
  --no-print-directory        Turn off -w, even if it was turned on implicitly.
  -W FILE, --what-if=FILE, --new-file=FILE, --assume-new=FILE
                              Consider FILE to be infinitely new.
  --warn-undefined-variables  Warn when an undefined variable is referenced.

This program built for x86_64-pc-linux-gnu
Report bugs to <bug-make@gnu.org>

builder for ‘/nix/store/cfaba0ilm8jmr81hzixgvncc28x1w05m-ghc-mod-5.7.0.0.drv’ failed with exit code 2
```
4) http://hydra.nixos.org/build/55835843
```

<no location info>: error:
    <command line>: can't load .so/.DLL for: /nix/store/7kbrifnm1f91fhrw8aw0iby5vqa5fbm4-swagger2-2.1.4/lib/ghc-8.0.2/x86_64-linux-ghc-8.0.2/libHSswagger2-2.1.4-1kRqCiIL0QwKbGKLLqXsWv-ghc8.0.2.so (/nix/store/7kbrifnm1f91fhrw8aw0iby5vqa5fbm4-swagger2-2.1.4/lib/ghc-8.0.2/x86_64-linux-ghc-8.0.2/libHSswagger2-2.1.4-1kRqCiIL0QwKbGKLLqXsWv-ghc8.0.2.so: undefined symbol: containerszm0zi5zi7zi1_DataziSetziBase_zdwzdcp1Data_closure)
```
5) http://hydra.nixos.org/build/55834386/nixlog/1/tail
```
/nix/store/fpyal1fxd0d25l2yiph17mqcvkck03nj-servant-0.9.1.1/lib/ghc-8.0.2/package.conf.d/servant-0.9.1.1.conf
ln: failed to create symbolic link '/nix/store/fpyal1fxd0d25l2yiph17mqcvkck03nj-servant-0.9.1.1/share/doc/servant': No such file or directory

builder for ‘/nix/store/gavw8rhi23cqhq2p6y2sk10k174i0l92-servant-0.9.1.1.drv’ failed with exit code 1
```
6) http://hydra.nixos.org/build/55835868/nixlog/1/tail
```
/nix/store/7r371c6ffpgn6w7yw9sdbw8kcnv1h22c-xmonad-0.13/lib/ghc-8.0.2/package.conf.d/xmonad-0.13.conf
mv: missing destination file operand after '/nix/store/7r371c6ffpgn6w7yw9sdbw8kcnv1h22c-xmonad-0.13/share/man/man1/'
Try 'mv --help' for more information.
```
