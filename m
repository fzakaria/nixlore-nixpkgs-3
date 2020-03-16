From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2020.2 -> 2020.3
Date: Mon, 16 Mar 2020 02:26:46 +0000
Message-ID: <82698.r374880855@nixpkgs.nixlore.dev>
In-Reply-To: <82698@nixpkgs.nixlore.dev>
References: <82698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82698#pullrequestreview-374880855
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When building with `nixpkg-review`, gnome-builder fails to build:

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jflabonte/.cache/nixpkgs-review/pr-82698/build.nix
builder for '/nix/store/5pn64ygch3w29lfwhacyq5qjlgrcwkfq-gnome-builder-3.34.1.drv' failed with exit code 1; last 10 log lines:
  /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc -Isrc/plugins/git/daemon/3185d7c@@gnome-builder-git@exe -Isrc/plugins/git/daemon -I../src/plugins/git/daemon -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/gio-unix-2.0 -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0 -I/nix/store/56rgn6k5vc151lhxwl8ghnbbk80yghj3-glib-2.62.5/lib/glib-2.0/include -I/nix/store/ln9dh808z3025hym62cg08dd0vbdvj84-libgit2-glib-0.99.0.1/include/libgit2-glib-1.0 -I/nix/store/mqp9bai8f37flvah86arp81cxh60y01i-libgit2-0.99.0/include -I/build/gnome-builder-3.34.1/build -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -std=gnu11 -Wcast-align -Wdeclaration-after-statement -Werror=address -Werror=array-bounds -Werror=empty-body -Werror=implicit -Werror=implicit-function-declaration -Werror=incompatible-pointer-types -Werror=init-self -Werror=int-conversion -Werror=int-to-pointer-cast -Werror=main -Werror=misleading-indentation -Werror=missing-braces -Werror=missing-include-dirs -Werror=nonnull -Werror=overflow -Werror=pointer-arith -Werror=pointer-to-int-cast -Werror=redundant-decls -Werror=return-type -Werror=sequence-point -Werror=shadow -Werror=strict-prototypes -Werror=trigraphs -Werror=undef -Werror=write-strings -Wformat-nonliteral -Werror=format-security -Werror=format=2 -Wignored-qualifiers -Wimplicit-function-declaration -Wlogical-op -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wnested-externs -Wno-cast-function-type -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wold-style-definition -Wpointer-arith -Wredundant-decls -Wstrict-prototypes -Wswitch-default -Wswitch-enum -Wundef -Wuninitialized -Wunused -fno-strict-aliasing -DHAVE_CONFIG_H -D_GNU_SOURCE -DIDE_COMPILATION -DG_DISABLE_CAST_CHECKS -DGIT_SSH=1 -MD -MQ 'src/plugins/git/daemon/3185d7c@@gnome-builder-git@exe/ipc-git-repository-impl.c.o' -MF 'src/plugins/git/daemon/3185d7c@@gnome-builder-git@exe/ipc-git-repository-impl.c.o.d' -o 'src/plugins/git/daemon/3185d7c@@gnome-builder-git@exe/ipc-git-repository-impl.c.o' -c ../src/plugins/git/daemon/ipc-git-repository-impl.c
  In file included from /nix/store/mqp9bai8f37flvah86arp81cxh60y01i-libgit2-0.99.0/include/git2.h:69,
                   from /nix/store/ln9dh808z3025hym62cg08dd0vbdvj84-libgit2-glib-0.99.0.1/include/libgit2-glib-1.0/libgit2-glib/ggit-annotated-commit.h:26,
                   from /nix/store/ln9dh808z3025hym62cg08dd0vbdvj84-libgit2-glib-0.99.0.1/include/libgit2-glib-1.0/libgit2-glib/ggit.h:24,
                   from ../src/plugins/git/daemon/ipc-git-repository-impl.c:23:
  ../src/plugins/git/daemon/ipc-git-repository-impl.c:36:5: error: token ""0.99"" is not valid in preprocessor expressions
     36 | #if LIBGIT2_SOVERSION >= 28
        |     ^~~~~~~~~~~~~~~~~
  [587/1140] Compiling C object 'src/plugins/git/daemon/3185d7c@@test-git@exe/meson-generated_.._ipc-git-repository.c.o'..
  ninja: build stopped: subcommand failed.
cannot build derivation '/nix/store/8n73drakc6klhr514annbib7ljw5fh0k-env.drv': 1 dependencies couldn't be built
[25 built (1 failed), 791 copied (6554.0 MiB), 1029.7 MiB DL]
error: build of '/nix/store/8n73drakc6klhr514annbib7ljw5fh0k-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82698
1 package failed to build:
gnome-builder

13 package built:
discover flatpak flatpak-builder gnome3.gnome-software haskellPackages.gi-ostree malcontent minishift ostree pantheon.appcenter pantheon.sideload rpm-ostree xdg-desktop-portal xdg-desktop-portal-gtk

$ nix-shell /home/jflabonte/.cache/nixpkgs-review/pr-82698/shell.nix
```
