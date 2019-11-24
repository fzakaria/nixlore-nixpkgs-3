From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 16:20:55 +0000
Message-ID: <73570.c557903786@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-557903786
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gamb That is interesting because for me it's failing.
```
......
if false; then \
  echo '#!/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrun' > camlheader && \
  echo '#!/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrun' > target_camlheader && \
  echo '#!/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrund' > camlheaderd && \
  echo '#!/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrund' > target_camlheaderd && \
  echo '#!' | tr -d '\012' > camlheader_ur; \
else \
  for suff in '' d; do \
    gcc -O -fno-defer-pop -Wall -D_FILE_OFFSET_BITS=64 -Wl,-E \
              -DRUNTIME_NAME='"/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrun'$suff'"' \
              header.c -o tmpheader && \
    strip tmpheader && \
    mv tmpheader camlheader$suff && \
    gcc -O -fno-defer-pop -Wall -D_FILE_OFFSET_BITS=64 -Wl,-E \
              -DRUNTIME_NAME='"/home/marek/.config/yarn/global/node_modules/bs-platform/native/4.02.3/bin/ocamlrun'$suff'"' \
              header.c -o tmpheader && \
    strip tmpheader && \
    mv tmpheader target_camlheader$suff; \
  done && \
  cp camlheader camlheader_ur; \
fi
strip: 'tmpheader': No such file
strip: 'tmpheader': No such file
../boot/ocamlrun ../boot/ocamlc -strict-sequence -w +33..39 -g -warn-error A -bin-annot -nostdlib -safe-string `./Compflags camlinternalFormatBasics.cmo` -c camlinternalFormatBasics.ml
../boot/ocamlrun ../boot/ocamlc -strict-sequence -w +33..39 -g -warn-error A -bin-annot -nostdlib -safe-string `./Compflags pervasives.cmi` -c pervasives.mli
strip: 'tmpheader': No such file
mv: cannot stat 'tmpheader': No such file or directory
make[2]: *** [Makefile:50: camlheader_ur] Error 1
make[2]: *** Waiting for unfinished jobs....
mv: cannot stat 'tmpheader': No such file or directory
make[2]: *** [Makefile:50: target_camlheader] Error 1
make[2]: Leaving directory '/home/marek/.config/yarn/global/node_modules/bs-platform/ocaml/stdlib'
make[1]: *** [Makefile:194: coldstart] Error 2
make[1]: Leaving directory '/home/marek/.config/yarn/global/node_modules/bs-platform/ocaml'
make: *** [Makefile:144: world.opt] Error 2
child_process.js:669
    throw err;
    ^

Error: Command failed: make -j9 world.opt && make install 
    at checkExecSyncError (child_process.js:629:11)
    at Object.execSync (child_process.js:666:13)
    at Object.build (/home/marek/.config/yarn/global/node_modules/bs-platform/scripts/buildocaml.js:73:8)
    at provideCompiler (/home/marek/.config/yarn/global/node_modules/bs-platform/scripts/install.js:339:34)
    at Object.<anonymous> (/home/marek/.config/yarn/global/node_modules/bs-platform/scripts/install.js:365:20)
    at Module._compile (internal/modules/cjs/loader.js:778:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:789:10)
```
At least in case of `yarn global add bs-platform`.

When it comes to avoiding installation via yarn I think you can define `shell.nix` with `shellHook` in which you can do the symlink of the package to `node_modules` though I haven't tried that myself.
