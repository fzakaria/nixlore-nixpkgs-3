From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Thu, 16 Apr 2020 12:40:07 +0000
Message-ID: <85100.c614627251@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-614627251
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: Adding `--nix-path nixpkgs=channel:nixos-20.03` as suggested by @cdepillabout solves the problem. Thank you!
```
# nix-channel --update
unpacking channels...
created 1 symlinks in user environment
```
Without any extra command line attributes:
```
$ stack new amy --verbose
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:24:45.574877: [debug] No project config file found, using defaults.
2020-04-16 13:24:45.579140: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:24:45.579103957 UTC]
2020-04-16 13:24:45.579538: [debug] Run from outside a project, using implicit global project config
2020-04-16 13:24:45.579804: [debug] Using resolver: lts-15.8 from implicit global project's config file: /home/amy/.stack/global-project/stack.yaml
2020-04-16 13:24:45.579902: [debug] Using package location completions from a lock file
2020-04-16 13:24:45.696585: [debug] PATH is: Just "/home/amy/.conda/condabin:/home/amy/wain-tools:/home/amy/bin:/home/amy/.local/bin:/home/amy/.cabal/bin:/home/amy/bin:/run/wrappers/bin:/home/amy/.nix-profile/bin:/etc/profiles/per-user/amy/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
2020-04-16 13:24:45.696752: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 13:24:45.696951: [debug] Run process: /run/current-system/sw/bin/nix-shell --pure -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/h5v845ybgqiix516jsmq3dycpjm9gp2f-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' 'new' 'amy' '--verbose'"
error: attribute 'ghc883' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```
With both the `nix-path` and `resolver` command line attributes:
```
$ stack --nix-path nixpkgs=channel:nixos-20.03 new amy --verbose --resolver lts-15.8
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:25:28.097708: [debug] No project config file found, using defaults.
2020-04-16 13:25:28.101618: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:25:28.101581954 UTC]
2020-04-16 13:25:28.102243: [debug] Using resolver: lts-15.8 specified on command line
2020-04-16 13:25:28.102302: [debug] Run from outside a project, using implicit global project config
2020-04-16 13:25:28.102566: [debug] Using package location completions from a lock file
2020-04-16 13:25:28.216099: [debug] PATH is: Just "/home/amy/.conda/condabin:/home/amy/wain-tools:/home/amy/bin:/home/amy/.local/bin:/home/amy/.cabal/bin:/home/amy/bin:/run/wrappers/bin:/home/amy/.nix-profile/bin:/etc/profiles/per-user/amy/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
2020-04-16 13:25:28.216165: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 13:25:28.216336: [debug] Run process: /run/current-system/sw/bin/nix-shell --pure -I nixpkgs=channel:nixos-20.03 -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/h5v845ybgqiix516jsmq3dycpjm9gp2f-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' '--nix-path' 'nixpkgs=channel:nixos-20.03' 'new' 'amy' '--verbose' '--resolver' 'lts-15.8'"
unpacking 'https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz'...
these paths will be fetched (134.39 MiB download, 1864.41 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
  /nix/store/16m4ybbdjpvcw4dawfid0xnnqgkpqss8-ghc-8.8.3-doc
  /nix/store/7azp14fh9dy5jfbhl5c2fk1gd1hkd7ja-patchelf-0.9
  /nix/store/gsij8yk5rw93q6fmpj4bgc4b750hj5z9-stdenv-linux
  /nix/store/j8nvpnyrprcffjd2hjm09dmv3842ndvp-ghc-8.8.3
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/16m4ybbdjpvcw4dawfid0xnnqgkpqss8-ghc-8.8.3-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7azp14fh9dy5jfbhl5c2fk1gd1hkd7ja-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/gsij8yk5rw93q6fmpj4bgc4b750hj5z9-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/j8nvpnyrprcffjd2hjm09dmv3842ndvp-ghc-8.8.3' from 'https://cache.nixos.org'...
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:27:19.987071: [debug] No project config file found, using defaults.
2020-04-16 13:27:19.990658: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:27:19.990629116 UTC]
2020-04-16 13:27:19.991071: [debug] Opening local template: "new-template.hsfiles"
2020-04-16 13:27:19.991178: [info] Downloading template "new-template" to create project "amy" in amy/ ...
2020-04-16 13:27:19.991225: [debug] Downloading /commercialhaskell/stack-templates/master/new-template.hsfiles
2020-04-16 13:27:20.322156: [debug] Opening local template: "/home/amy/.stack/templates/new-template.hsfiles"
2020-04-16 13:27:20.324995: [info] 
The following parameters were needed by the template but not provided: author-name
You can provide them in /home/amy/.stack/config.yaml, like this:
templates:
  params:
    author-name: value
Or you can pass each one as parameters like this:
stack new amy new-template -p "author-name:value"

2020-04-16 13:27:20.327039: [info] 
The following parameters were needed by the template but not provided: author-email, author-name, category, copyright, github-username
You can provide them in /home/amy/.stack/config.yaml, like this:
templates:
  params:
    author-email: value
    author-name: value
    category: value
    copyright: value
    github-username: value
Or you can pass each one as parameters like this:
stack new amy new-template -p "author-email:value" -p "author-name:value" -p "category:value" -p "copyright:value" -p "github-username:value"

2020-04-16 13:27:20.329610: [info] Looking for .cabal or package.yaml files to use to init the project.
2020-04-16 13:27:20.330453: [info] Using cabal packages:
2020-04-16 13:27:20.330562: [info] - amy/

2020-04-16 13:27:20.330684: [debug] Running hpack on /home/amy/dev-using-stack/amy/package.yaml
2020-04-16 13:27:20.339691: [debug] hpack generated a modified version of /home/amy/dev-using-stack/amy/amy.cabal
2020-04-16 13:27:20.456613: [debug] Downloading /fpco/stackage-content/master/stack/global-hints.yaml
2020-04-16 13:27:20.659653: [info] Selected resolver: lts-15.8
2020-04-16 13:27:20.661416: [info] Initialising configuration using resolver: lts-15.8
2020-04-16 13:27:20.661484: [info] Total number of user packages considered: 1
2020-04-16 13:27:20.661526: [info] Writing configuration to file: amy/stack.yaml
2020-04-16 13:27:20.661894: [info] All done.
```
With just the `nix-path` attribute:
```
$ rm -rf amy
$ stack --nix-path nixpkgs=channel:nixos-20.03 new amy --verbose
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:32:42.385136: [debug] No project config file found, using defaults.
2020-04-16 13:32:42.389245: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:32:42.389210078 UTC]
2020-04-16 13:32:42.389636: [debug] Run from outside a project, using implicit global project config
2020-04-16 13:32:42.389896: [debug] Using resolver: lts-15.8 from implicit global project's config file: /home/amy/.stack/global-project/stack.yaml
2020-04-16 13:32:42.390142: [debug] Using package location completions from a lock file
2020-04-16 13:32:42.506719: [debug] PATH is: Just "/home/amy/.conda/condabin:/home/amy/wain-tools:/home/amy/bin:/home/amy/.local/bin:/home/amy/.cabal/bin:/home/amy/bin:/run/wrappers/bin:/home/amy/.nix-profile/bin:/etc/profiles/per-user/amy/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
2020-04-16 13:32:42.506807: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 13:32:42.506971: [debug] Run process: /run/current-system/sw/bin/nix-shell --pure -I nixpkgs=channel:nixos-20.03 -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/h5v845ybgqiix516jsmq3dycpjm9gp2f-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' '--nix-path' 'nixpkgs=channel:nixos-20.03' 'new' 'amy' '--verbose'"
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:32:43.511006: [debug] No project config file found, using defaults.
2020-04-16 13:32:43.514271: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:32:43.514238334 UTC]
2020-04-16 13:32:43.514644: [debug] Opening local template: "new-template.hsfiles"
2020-04-16 13:32:43.514749: [info] Downloading template "new-template" to create project "amy" in amy/ ...
2020-04-16 13:32:43.514793: [debug] Downloading /commercialhaskell/stack-templates/master/new-template.hsfiles
2020-04-16 13:32:43.852056: [debug] Opening local template: "/home/amy/.stack/templates/new-template.hsfiles"
2020-04-16 13:32:43.854679: [info] 
The following parameters were needed by the template but not provided: author-name
You can provide them in /home/amy/.stack/config.yaml, like this:
templates:
  params:
    author-name: value
Or you can pass each one as parameters like this:
stack new amy new-template -p "author-name:value"

2020-04-16 13:32:43.856757: [info] 
The following parameters were needed by the template but not provided: author-email, author-name, category, copyright, github-username
You can provide them in /home/amy/.stack/config.yaml, like this:
templates:
  params:
    author-email: value
    author-name: value
    category: value
    copyright: value
    github-username: value
Or you can pass each one as parameters like this:
stack new amy new-template -p "author-email:value" -p "author-name:value" -p "category:value" -p "copyright:value" -p "github-username:value"

2020-04-16 13:32:43.859347: [info] Looking for .cabal or package.yaml files to use to init the project.
2020-04-16 13:32:43.860130: [info] Using cabal packages:
2020-04-16 13:32:43.860238: [info] - amy/

2020-04-16 13:32:43.860383: [debug] Running hpack on /home/amy/dev-using-stack/amy/package.yaml
2020-04-16 13:32:43.864232: [debug] hpack generated a modified version of /home/amy/dev-using-stack/amy/amy.cabal
2020-04-16 13:32:43.871637: [debug] Downloading snapshot versions file from https://s3.amazonaws.com/haddock.stackage.org/snapshots.json
2020-04-16 13:32:44.376088: [debug] Done downloading and parsing snapshot versions file
2020-04-16 13:32:44.376246: [info] Selecting the best among 17 snapshots...

2020-04-16 13:32:44.509933: [info] * Matches lts-15.8
2020-04-16 13:32:44.510027: [info] 
2020-04-16 13:32:44.510071: [info] Selected resolver: lts-15.8
2020-04-16 13:32:44.510210: [info] Initialising configuration using resolver: lts-15.8
2020-04-16 13:32:44.510257: [info] Total number of user packages considered: 1
2020-04-16 13:32:44.510295: [info] Writing configuration to file: amy/stack.yaml
2020-04-16 13:32:44.510619: [info] All done.
```
With just the `resolver` attribute:
```
$ rm -rf amy
$ stack new amy --verbose --resolver lts-15.8
2.1.3.1 x86_64 hpack-0.33.0
2020-04-16 13:33:45.178485: [debug] No project config file found, using defaults.
2020-04-16 13:33:45.182333: [debug] SELECT COUNT(*) FROM "last_performed" WHERE ("action"=?) AND ("timestamp">=?); [PersistInt64 1,PersistUTCTime 2020-04-15 12:33:45.182296127 UTC]
2020-04-16 13:33:45.182907: [debug] Using resolver: lts-15.8 specified on command line
2020-04-16 13:33:45.182974: [debug] Run from outside a project, using implicit global project config
2020-04-16 13:33:45.183248: [debug] Using package location completions from a lock file
2020-04-16 13:33:45.299865: [debug] PATH is: Just "/home/amy/.conda/condabin:/home/amy/wain-tools:/home/amy/bin:/home/amy/.local/bin:/home/amy/.cabal/bin:/home/amy/bin:/run/wrappers/bin:/home/amy/.nix-profile/bin:/etc/profiles/per-user/amy/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
2020-04-16 13:33:45.299934: [debug] Using a nix-shell environment with nix packages: haskell.compiler.ghc883, git, gcc, gmp
2020-04-16 13:33:45.300097: [debug] Run process: /run/current-system/sw/bin/nix-shell --pure -E "with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc883 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG=\"en_US.UTF-8\";} \"\"" --run "'/nix/store/h5v845ybgqiix516jsmq3dycpjm9gp2f-stack-2.1.3.1/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.1.3.1' 'new' 'amy' '--verbose' '--resolver' 'lts-15.8'"
error: attribute 'ghc883' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```
