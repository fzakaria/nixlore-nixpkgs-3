From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build grub with nixpkgs e5e27cfd647acb
Date: Wed, 09 Apr 2014 16:59:43 +0000
Message-ID: <2191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2191
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub fails with nixos-rebuild switch -I nixpkgs=/home/lethal/nixpkgs

```
[3s[agcc -DHAVE_CONFIG_H -I.   -Wall -W -I./include -DGRUB_UTIL=1 -DGRUB_LIBDIR=\"/nix/store/l7r30vnrlwmw5j8jqixqm5jbxbm9c8jz-grub-2.00/lib/grub\" -DLOCALEDIR=\"/nix/store/l7r30vnrlwmw5j8jqixqm5jbxbm9c8jz-grub-2.00/share/locale\" -DGRUB_FILE=\"grub_script.tab.c\" -I. -I. -I. -I. -I./include -I./include  -I./grub-core/lib/minilzo -I./grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -Wall -W -Wshadow -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Wattributes -Wcast-align -Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmultichar -Wnonnull -Woverflow -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wnested-externs -Wstrict-prototypes -Wpointer-sign -Werror  -fno-builtin -Wno-undef -Wno-error=missing-noreturn               -c -o libgrubmods_a-grub_script.tab.o `test -f 'grub_script.tab.c' || echo './'`grub_script.tab.c
[q[pbuilding libgrubmods_a-grub_script.yy.o
[3s[agcc -DHAVE_CONFIG_H -I.   -Wall -W -I./include -DGRUB_UTIL=1 -DGRUB_LIBDIR=\"/nix/store/l7r30vnrlwmw5j8jqixqm5jbxbm9c8jz-grub-2.00/lib/grub\" -DLOCALEDIR=\"/nix/store/l7r30vnrlwmw5j8jqixqm5jbxbm9c8jz-grub-2.00/share/locale\" -DGRUB_FILE=\"grub_script.yy.c\" -I. -I. -I. -I. -I./include -I./include  -I./grub-core/lib/minilzo -I./grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -Wall -W -Wshadow -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Wattributes -Wcast-align -Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmultichar -Wnonnull -Woverflow -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wnested-externs -Wstrict-prototypes -Wpointer-sign -Werror  -fno-builtin -Wno-undef -Wno-error=missing-noreturn               -c -o libgrubmods_a-grub_script.yy.o `test -f 'grub_script.yy.c' || echo './'`grub_script.yy.c
grub_script.yy.c:2354:13: error: 'yy_fatal_error' defined but not used [-Werror=unused-function]
 static void yy_fatal_error (yyconst char* msg , yyscan_t yyscanner)
             ^
cc1: all warnings being treated as errors
make[2]: *** [libgrubmods_a-grub_script.yy.o] Error 1
make[2]: Leaving directory `/tmp/nix-build-grub-2.00.drv-0/grub-2.00'
[q[qmake[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-grub-2.00.drv-0/grub-2.00'
[q[qmake: *** [all] Error 2
[q[q[qbuilder for `/nix/store/8bc5j82vbhk7dsnz3vm06489pa5vsnxa-grub-2.00.drv' failed with exit code 2
cannot build derivation `/nix/store/bf0cca8ffvfbh0m1hiir075b69c4yzqa-grub-config.xml.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/xdah26j67hxs8rrcms6iaxkfwq8mc8c6-nixos-14.04pre-e5e27cf.drv': 1 dependencies couldn't be built
error: build of `/nix/store/xdah26j67hxs8rrcms6iaxkfwq8mc8c6-nixos-14.04pre-e5e27cf.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2191
