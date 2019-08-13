From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 13 Aug 2019 18:04:09 +0000
Message-ID: <65724.c520943000@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-520943000
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the following outputs:
```
  outputs = [ "out" "bin" "dev" "lib" ];
```
And it failed with the following log at the fixup phase:
```
post-installation fixup
Moving /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/include to /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev/include
rmdir: failed to remove '/nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0': Directory not empty
Moving /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/share/pkgconfig to /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev/share/pkgconfig
rmdir: failed to remove '/nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/share': Directory not empty
Patching '/nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev/share/pkgconfig/sequoia-openpgp.pc' includedir to output /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev
Patching '/nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev/share/pkgconfig/sequoia.pc' includedir to output /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/lib/sequoia/sequoia-public-key-store
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/lib/libsequoia_openpgp_ffi.so.0.9.0
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/lib/libsequoia_ffi.so.0.9.0
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/lib/python3.7/site-packages/sequoia-0.1.0-py3.7-linux-x86_64.egg/_sequoia.abi3.so
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/bin/sq
shrinking /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/bin/sqv
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/lib  /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0/bin
patching script interpreter paths in /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0
checking for references to /build/ in /nix/store/kwwn2m1bwfjzh4afj9jagk2ddb7i4pnz-sequoia-0.9.0...
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev
checking for references to /build/ in /nix/store/dkkxphl0dim1hjim2la972v97nka3fmy-sequoia-0.9.0-dev...
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
pytestcachePhase
builder for '/nix/store/168kvccw60h84g8d96lri2nvqnxjr8zx-sequoia-0.9.0.drv' failed to produce output path '/nix/store/aq7d4cz1vz6b7as24rnjlnahgqnxhh89-sequoia-0.9.0-bin'
error: build of '/nix/store/168kvccw60h84g8d96lri2nvqnxjr8zx-sequoia-0.9.0.drv' failed
```
I agree we should try to split the outputs. But even using only the outputs `"out" "bin" "dev"` is failing similarly:
```
post-installation fixup
Moving /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/include to /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev/include
rmdir: failed to remove '/nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0': Directory not empty
Moving /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/share/pkgconfig to /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev/share/pkgconfig
rmdir: failed to remove '/nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/share': Directory not empty
Patching '/nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev/share/pkgconfig/sequoia-openpgp.pc' includedir to output /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev
Patching '/nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev/share/pkgconfig/sequoia.pc' includedir to output /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/lib/sequoia/sequoia-public-key-store
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/lib/libsequoia_openpgp_ffi.so.0.9.0
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/lib/libsequoia_ffi.so.0.9.0
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/lib/python3.7/site-packages/sequoia-0.1.0-py3.7-linux-x86_64.egg/_sequoia.abi3.so
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/bin/sq
shrinking /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/bin/sqv
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/lib  /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0/bin
patching script interpreter paths in /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0
checking for references to /build/ in /nix/store/y60gs9d4zqpqk2rblg47ggd006sbzan5-sequoia-0.9.0...
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev
strip is /nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev
checking for references to /build/ in /nix/store/1hvm49pdcnq38fa4kxhrbls3bzm5hxhg-sequoia-0.9.0-dev...
pytestcachePhase
builder for '/nix/store/7z2jsps4402m4n7bapjgmpqq573wa0vb-sequoia-0.9.0.drv' failed to produce output path '/nix/store/k5yln88kp27105hp8fhly1nvxba4h90n-sequoia-0.9.0-bin'
error: build of '/nix/store/7z2jsps4402m4n7bapjgmpqq573wa0vb-sequoia-0.9.0.drv' failed
```
I couldn't figure out yet exactly where's the failure..

Would you be willing to merge this only if the outputs are split? Would it be OK if I'd totally drop the use of standard `pkgs/build-support/setup-hooks/multiple-outputs.sh`. If so, then should I just use my own `fixupPhase`? Or perhaps I can get away with using `preFixup`?
