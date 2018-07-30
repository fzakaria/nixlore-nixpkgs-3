From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Mon, 30 Jul 2018 12:32:18 +0000
Message-ID: <44148.rc206115210@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205969979@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205969979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206115210
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    unzip $src
> +
> +    cd "java_card_kit-${underscoreVersion}"
> +    unzip "java_card_kit-${underscoreVersion}-rr-bin-linux-do.zip"
> +
> +    chmod +x bin/{apdutool,capdump,capgen,converter,cref,exp2text,jcwde,scriptgen,verifycap,verifyexp,verifyrev}
> +    chmod u+w bin/cref
> +    patchelf --set-interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" bin/cref

There's no output from `ldd` (it's a shared library), but here is the output from `readelf -d`:
```
Dynamic section at offset 0x20a0 contains 23 entries:
  Tag        Type                         Name/Value
 0x0000001d (RUNPATH)                    Library runpath: [/nix/store/n962knaz7h3qjdjf01g6r0dwld9qswyc-pcsclite-1.8.23/lib]
 0x00000001 (NEEDED)                     Shared library: [libpcsclite.so]
 0x00000001 (NEEDED)                     Shared library: [libc.so.6]
 0x00000001 (NEEDED)                     Shared library: [libnsl.so.1]
 0x0000000c (INIT)                       0x50c
 0x0000000d (FINI)                       0x684
 0x00000004 (HASH)                       0xb4
 0x00000005 (STRTAB)                     0x2188
 0x00000006 (SYMTAB)                     0x18c
 0x0000000a (STRSZ)                      240 (bytes)
 0x0000000b (SYMENT)                     16 (bytes)
 0x00000003 (PLTGOT)                     0x17a0
 0x00000002 (PLTRELSZ)                   16 (bytes)
 0x00000014 (PLTREL)                     REL
 0x00000017 (JMPREL)                     0x4fc
 0x00000011 (REL)                        0x4d4
 0x00000012 (RELSZ)                      40 (bytes)
 0x00000013 (RELENT)                     8 (bytes)
 0x6ffffffe (VERNEED)                    0x4b4
 0x6fffffff (VERNEEDNUM)                 1
 0x6ffffff0 (VERSYM)                     0x46c
 0x6ffffffa (RELCOUNT)                   2
 0x00000000 (NULL)                       0x0
```

So from what I can tell it's not adding `${glibc}/lib` (for `libc.so.6`) in the `RUNPATH`. (and it didn't add the `libnsl.so.1` either but that's pretty normal) Hence my attempts to add it into `buildInputs` :)
