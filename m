From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed dreams seems broken.
Date: Thu, 07 Jan 2016 06:28:19 +0000
Message-ID: <12031.c169566941@nixpkgs.nixlore.dev>
In-Reply-To: <12031@nixpkgs.nixlore.dev>
References: <12031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12031#issuecomment-169566941
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivation: https://gist.github.com/jgillich/37183d379a952fcfc180

Output:

```
[  7%] Linking CXX executable ../../../games/xmlversion
/nix/store/3wjska842abcj7k36jnk5233i2x83c66-binutils-2.23.1/bin/ld: cannot find -lportability_static
collect2: error: ld returned 1 exit status
src/tools/xmlversion/CMakeFiles/xmlversion.dir/build.make:98: recipe for target 'games/xmlversion' failed
make[2]: *** [games/xmlversion] Error 1
CMakeFiles/Makefile2:2330: recipe for target 'src/tools/xmlversion/CMakeFiles/xmlversion.dir/all' failed
make[1]: *** [src/tools/xmlversion/CMakeFiles/xmlversion.dir/all] Error 2
Makefile:149: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/fdd5n34wdvavsq4jasjphilnin625b5a-speed-dreams-2.1.0-r5799.drv’ failed with exit code 2
error: build of ‘/nix/store/fdd5n34wdvavsq4jasjphilnin625b5a-speed-dreams-2.1.0-r5799.drv’ failed
```

No idea where `portability_static` is supposed to come from.. cc maintainers @viric @7c6f434c
