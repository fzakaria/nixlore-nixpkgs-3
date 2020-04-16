From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Thu, 16 Apr 2020 01:54:05 +0000
Message-ID: <85100.c614368889@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-614368889
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mhwombat Hmm, I'm not able to reproduce this locally.

My guess is that your 20.03 checkout is just too old?  Can you try running `sudo nix-channel --update` and trying again?

On my 19.09 system, `stack` can't find `ghc883` and I get a similar error to you:
```console
$ stack new amy --verbose --resolver lts-15.8
2.1.3.1 x86_64 hpack-0.32.0
2020-04-16 10:49:09.432728: [debug] No project config file found, using defaults.
2020-04-16 10:49:09.436541: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 01:49:09.436515796 UTC]
2020-04-16 10:49:09.436921: [debug] Using resolver: lts-15.8 specified on command line
2020-04-16 10:49:09.439162: [debug] Run from outside a project, using implicit global project config
2020-04-16 10:49:09.439493: [debug] Using package location completions from a lock file
2020-04-16 10:49:09.547812: [debug] PATH is: Just "/home/illabout/bin:/run/wrappers/bin:/home/illabout/.nix-profile/bin:/etc/profiles/per-user/illabout/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/illabout/docs/code/bin:/home/illabout/filesystem/vbox-start-vm/bin:/home/illabout/filesystem/vbox-vm-status/bin:/home/illabout/.local/bin"
2020-04-16 10:49:09.547881: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 10:49:09.548038: [debug] Run process: /run/current-system/sw/bin/nix-shell -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' 'new' 'amy' '--verbose' '--resolver' 'lts-15.8'"
error: attribute 'ghc883' missing, at (string):1:43
```
However, if I explicitly use the latest 20.03 channel, it works:
```console
$ stack --nix-path nixpkgs=channel:nixos-20.03 new amy --verbose --resolver lts-15.8
2.1.3.1 x86_64 hpack-0.32.0
2020-04-16 10:49:16.059878: [debug] No project config file found, using defaults.
2020-04-16 10:49:16.063517: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 01:49:16.063491859 UTC]
2020-04-16 10:49:16.066337: [debug] Using resolver: lts-15.8 specified on command line
2020-04-16 10:49:16.066388: [debug] Run from outside a project, using implicit global project config
2020-04-16 10:49:16.066731: [debug] Using package location completions from a lock file
2020-04-16 10:49:16.171368: [debug] PATH is: Just "/home/illabout/bin:/run/wrappers/bin:/home/illabout/.nix-profile/bin:/etc/profiles/per-user/illabout/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/illabout/docs/code/bin:/home/illabout/filesystem/vbox-start-vm/bin:/home/illabout/filesystem/vbox-vm-status/bin:/home/illabout/.local/bin"
2020-04-16 10:49:16.171436: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 10:49:16.171582: [debug] Run process: /run/current-system/sw/bin/nix-shell -I nixpkgs=channel:nixos-20.03 -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' '--nix-path' 'nixpkgs=channel:nixos-20.03' 'new' 'amy' '--verbose' '--resolver' 'lts-15.8'"
unpacking 'https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz'...
these paths will be fetched (235.18 MiB download, 2511.80 MiB unpacked):
  /nix/store/0infa8sv151a1j6zz6lizbpmwv4ksh67-gcc-9.2.0-lib
  /nix/store/0lz7rh46shm3cmd4ac8xxc4j1cav7rwa-db-4.8.30
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
...
copying path '/nix/store/hx63qkip16i4wifaqgxwrrmxj4az53h1-git-2.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1v0410l20p343l6cvpijz8bi4if2ysh6-gcc-wrapper-9.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j8nvpnyrprcffjd2hjm09dmv3842ndvp-ghc-8.8.3' from 'https://cache.nixos.org'...
2.1.3.1 x86_64 hpack-0.32.0
2020-04-16 10:52:41.887163: [debug] No project config file found, using defaults.
2020-04-16 10:52:41.894235: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 01:52:41.894208889 UTC]
2020-04-16 10:52:41.894853: [debug] Opening local template: "new-template.hsfiles"
2020-04-16 10:52:41.895008: [info] Downloading template "new-template" to create project "amy" in amy/ ...
2020-04-16 10:52:41.895048: [debug] Downloading /commercialhaskell/stack-templates/master/new-template.hsfiles
2020-04-16 10:52:42.637539: [debug] Opening local template: "/home/illabout/.stack/templates/new-template.hsfiles"
2020-04-16 10:52:42.644131: [info] 
The following parameters were needed by the template but not provided: category
You can provide them in /home/illabout/.stack/config.yaml, like this:
templates:
  params:
    category: value
Or you can pass each one as parameters like this:
stack new amy new-template -p "category:value"

2020-04-16 10:52:42.647703: [info] Looking for .cabal or package.yaml files to use to init the project.
2020-04-16 10:52:42.648714: [info] Using cabal packages:
2020-04-16 10:52:42.648975: [info] - amy/

2020-04-16 10:52:42.649182: [debug] Running hpack on /home/illabout/temp/amy/package.yaml
2020-04-16 10:52:42.654990: [debug] hpack generated a modified version of /home/illabout/temp/amy/amy.cabal
2020-04-16 10:52:42.773742: [info] Could not find local global hints for ghc-8.8.3, forcing a redownload
2020-04-16 10:52:42.773838: [debug] Downloading /fpco/stackage-content/master/stack/global-hints.yaml
2020-04-16 10:52:43.159984: [info] Selected resolver: lts-15.8
2020-04-16 10:52:43.162304: [info] Initialising configuration using resolver: lts-15.8
2020-04-16 10:52:43.162409: [info] Total number of user packages considered: 1
2020-04-16 10:52:43.162469: [info] Writing configuration to file: amy/stack.yaml
2020-04-16 10:52:43.162959: [info] All done.
$ cd amy/
$ stack --nix-path nixpkgs=channel:nixos-20.03 build
Stack has not been tested with GHC versions above 8.6, and using 8.8.3, this may fail
Stack has not been tested with Cabal versions above 2.4, but version 3.0.1.0 was found, this may fail
[1 of 2] Compiling Main             ( /home/illabout/.stack/setup-exe-src/setup-mPHDZzAJ.hs, /home/illabout/.stack/setup-exe-src/setup-mPHDZzAJ.o )
[2 of 2] Compiling StackSetupShim   ( /home/illabout/.stack/setup-exe-src/setup-shim-mPHDZzAJ.hs, /home/illabout/.stack/setup-exe-src/setup-shim-mPHDZzAJ.o )
Linking /home/illabout/.stack/setup-exe-cache/x86_64-linux-nix/tmp-Cabal-simple_mPHDZzAJ_3.0.1.0_ghc-8.8.3 ...
Building all executables for `amy' once. After a successful build of all of them, only specified executables will be rebuilt.
amy> configure (lib + exe)
Configuring amy-0.1.0.0...
amy> build (lib + exe)
Preprocessing library for amy-0.1.0.0..
Building library for amy-0.1.0.0..
[1 of 2] Compiling Lib
[2 of 2] Compiling Paths_amy
Preprocessing executable 'amy-exe' for amy-0.1.0.0..
Building executable 'amy-exe' for amy-0.1.0.0..
[1 of 2] Compiling Main
[2 of 2] Compiling Paths_amy
Linking .stack-work/dist/x86_64-linux-nix/Cabal-3.0.1.0/build/amy-exe/amy-exe ...
amy> copy/register
Installing library in /home/illabout/temp/amy/.stack-work/install/x86_64-linux-nix/9a9a894d1b56ea1bb5f06427f64aa5825608a54b62989de56245cc86e933e9e8/8.8.3/lib/x86_64-linux-ghc-8.8.3/amy-0.1.0.0-IHQiHzGCnZ02eIMWqu1a4F
Installing executable amy-exe in /home/illabout/temp/amy/.stack-work/install/x86_64-linux-nix/9a9a894d1b56ea1bb5f06427f64aa5825608a54b62989de56245cc86e933e9e8/8.8.3/bin
Registering library for amy-0.1.0.0..
```
