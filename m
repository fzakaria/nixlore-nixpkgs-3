From: "steinitznavican" <steinitznavican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Tue, 30 Jul 2019 15:05:00 +0000
Message-ID: <64195.c516460358@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-516460358
X-GitHub-Login: steinitznavican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this

```
  postInstall = ''
                  mkdir $out/easytofind
                  echo $(ls) > $out/easytofind/foo.txt
                  cp -r LapackTest $out/easytofind/LapackTest
                  cd $out/easytofind/LapackTest
                  make
                  ./ltest > $out/easytofind/ltest.out
                '';
```

but sadly don't get what I wanted

```
/nix/store/sy5iwww8nc4a7mdb3ls44q96i0kxy2dx-cmake-3.14.5/bin/cmake -S/private/var/folders/1g/xdjj8dy15k932b80r197qcnr0000gp/T/nix-build-sundials-3.2.1.drv-0/sundials-3.2.1/build/LapackTest -B/private/var/folders/1g/xdjj8dy15k932b80r197qcnr0000gp/T/nix-build-sundials-3.2.1.drv-0/sundials-3.2.1/build/LapackTest --check-build-system CMakeFiles/Makefile.cmake 0
-- The C compiler identification is Clang 7.1.0
-- Check for working C compiler: /nix/store/b8i7jqbkq80h6v03pnnkpihiq72iplwq-clang-wrapper-7.1.0/bin/clang
-- Check for working C compiler: /nix/store/b8i7jqbkq80h6v03pnnkpihiq72iplwq-clang-wrapper-7.1.0/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /private/var/folders/1g/xdjj8dy15k932b80r197qcnr0000gp/T/nix-build-sundials-3.2.1.drv-0/sundials-3.2.1/build/LapackTest
/nix/store/sy5iwww8nc4a7mdb3ls44q96i0kxy2dx-cmake-3.14.5/bin/cmake -E cmake_progress_start /private/var/folders/1g/xdjj8dy15k932b80r197qcnr0000gp/T/nix-build-sundials-3.2.1.drv-0/sundials-3.2.1/build/LapackTest/CMakeFiles /private/var/folders/1g/xdjj8dy15k932b80r197qcnr0000gp/T/nix-build-sundials-3.2.1.drv-0/sundials-3.2.1/build/LapackTest/CMakeFiles/progress.marks
make -f CMakeFiles/Makefile2 all
make[1]: Entering directory '/nix/store/s41pkl0pjqxfq2hxfcmfc03205njp4sc-sundials-3.2.1/easytofind/LapackTest'
make[1]: CMakeFiles/Makefile2: No such file or directory
make[1]: *** No rule to make target 'CMakeFiles/Makefile2'.  Stop.
make[1]: Leaving directory '/nix/store/s41pkl0pjqxfq2hxfcmfc03205njp4sc-sundials-3.2.1/easytofind/LapackTest'
make: *** [Makefile:87: all] Error 2
```
