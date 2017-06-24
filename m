From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 24 Jun 2017 20:09:43 +0000
Message-ID: <24844.c310862916@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-310862916
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `-v` to the flags shows that `collect2` still gets the absolute path, and calling `collect2` manually and adding `-v` to its flags shows that `ld` also gets the absolute path:
```
/nix/store/b43ww9wkpwjxha7ql7mizxpa2vb6yk5r-gcc-wrapper-5.4.0/bin/ld -v -plugin /nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/libexec/gcc/x86_64-unknown-linux-gnu/5.4.0/liblto_plugin.so -plugin-opt=/nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/libexec/gcc/x86_64-unknown-linux-gnu/5.4.0/lto-wrapper -plugin-opt=-fresolution=/run/user/1000/ccR5OZQi.res -plugin-opt=-pass-through=-lgcc -plugin-opt=-pass-through=-lgcc_s -plugin-opt=-pass-through=-lc -plugin-opt=-pass-through=-lgcc -plugin-opt=-pass-through=-lgcc_s --eh-frame-hdr -m elf_x86_64 -dynamic-linker /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib64/ld-linux-x86-64.so.2 -z relro -z now /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/crt1.o /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/crti.o /nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/crtbegin.o -L/nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib -L/nix/store/89bjrnjb8c9vvhzb92fz832x6fwg3kbj-gcc-5.4.0-lib/lib -L/nix/store/89bjrnjb8c9vvhzb92fz832x6fwg3kbj-gcc-5.4.0-lib/lib -L/nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib -L/nix/store/b43ww9wkpwjxha7ql7mizxpa2vb6yk5r-gcc-wrapper-5.4.0/bin -L/nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0 -L/nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/../../../../lib64-L/nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/../../.. -dynamic-linker /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/ld-linux-x86-64.so.2 test.o result/lib/libfoo.so -rpath /nix/store/jdhfkxysk2li6h67wih3z6ikbqzmn30r-shell/lib64 -rpath /nix/store/jdhfkxysk2li6h67wih3z6ikbqzmn30r-shell/lib -lgcc --as-needed -lgcc_s --no-as-needed -lc -lgcc --as-needed -lgcc_s --no-as-needed /nix/store/my9f454r82wy6jv3x7bvvpx6hffcahsj-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/crtend.o /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/crtn.o
```
