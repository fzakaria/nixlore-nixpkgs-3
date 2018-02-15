From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson sometimes generates incorrect GIR paths
Date: Thu, 15 Feb 2018 01:03:16 +0000
Message-ID: <34988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some packages, a wrong path to the library is generated. For example, `fwupd` produces an extra `libfwupd` directory:

```ShellSession
$ cat $(nix-build -A fwupd)/share/gir-1.0/Fwupd-2.0.gir | grep libfwupd
             shared-library="/nix/store/mnjbmk19k7r4256d7gqdlf6iqbi089y7-fwupd-1.0.4/lib/libfwupd/libfwupd.so.2"
```

Now, the typelib path is supposed to be addressed by https://github.com/NixOS/nixpkgs/pull/31453. It only works when typelibdir is an absolute path but apparently that is not the problem here (it is [already absolute](https://github.com/hughsie/fwupd/blob/6a029ba2f6d13f5bc9433aeb947da35a5f07e6b1/meson.build#L236)). Possibly a bug in the [gobject-introspecton patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch)?

This is how the gir file is built (add `ninjaFlags = "-v";` to `fwupd` expression):

```
[39/223] /nix/store/275wyhj6wf72dlx0806jxnpn0sxl43nv-gobject-introspection-1.54.1-dev/bin/g-ir-scanner -I/nix/store/275wyhj6wf72dlx0806jxnpn0sxl43nv-gobject-introspection-1.54.1-dev/include/gobject-introspection-1.0 -I/nix/store/yz0kpbxsb3lxzy4mz4mj50s9sm4456gn-glib-2.54.3-dev/include/glib-2.0 -I/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib/glib-2.0/include --no-libtool --namespace=Fwupd --nsversion=2.0 --warn-all --output libfwupd/Fwupd-2.0.gir -I/build/fwupd-1.0.4/libfwupd -I/build/fwupd-1.0.4/build/libfwupd -I./libfwupd/.. -I../libfwupd/.. --filelist=/build/fwupd-1.0.4/build/libfwupd/fwupd@sha/Fwupd_2.0_gir_filelist --include=Gio-2.0 --include=GObject-2.0 --include=Soup-2.4 --symbol-prefix=fwupd --identifier-prefix=Fwupd --pkg-export=fwupd --cflags-begin -fstack-protector-strong -Waggregate-return -Wunused -Warray-bounds -Wcast-align -Wclobbered -Wdeclaration-after-statement -Wduplicated-cond -Wempty-body -Wformat=2 -Wformat-nonliteral -Wformat-security -Wformat-signedness -Wignored-qualifiers -Wimplicit-function-declaration -Winit-self -Wlogical-op -Wmissing-declarations -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wmissing-parameter-type -Wmissing-prototypes -Wnested-externs -Wno-error=cpp -Wno-discarded-qualifiers -Wno-missing-field-initializers -Wno-strict-aliasing -Wno-suggest-attribute=format -Wno-unused-parameter -Wnull-dereference -Wold-style-definition -Woverride-init -Wpointer-arith -Wredundant-decls -Wreturn-type -Wshadow -Wsign-compare -Wstrict-aliasing -Wstrict-prototypes -Wswitch-default -Wtype-limits -Wundef -Wuninitialized -Wunused-but-set-variable -Wunused-variable -Wwrite-strings -D_DEFAULT_SOURCE -DFWUPD_DISABLE_DEPRECATED -I./libfwupd/.. -I../libfwupd/.. -I/nix/store/yz0kpbxsb3lxzy4mz4mj50s9sm4456gn-glib-2.54.3-dev/include/gio-unix-2.0/ -I/nix/store/yz0kpbxsb3lxzy4mz4mj50s9sm4456gn-glib-2.54.3-dev/include/glib-2.0 -I/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib/glib-2.0/include -I/nix/store/smw2d05fjna0nq930fv4ppgqlh7lmv48-libsoup-2.60.2-dev/include/libsoup-2.4 -I/nix/store/gz5alm6sfd87xn3k82y9xg74xzx37jby-json-glib-1.4.2-dev/include/json-glib-1.0 --cflags-end -L/build/fwupd-1.0.4/build/libfwupd -L/nix/store/jarc6ksyzqkwa4qpxs5dg07cfqzagw8m-json-glib-1.4.2/lib --extra-library=gobject-2.0 --extra-library=gio-2.0 -L/nix/store/qag0629fzp901skyyvrjjyxh4ga66j62-libsoup-2.60.2/lib --extra-library=soup-2.4 -L/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib --extra-library=json-glib-1.0 --extra-library=glib-2.0 --library fwupd
g-ir-scanner: link: gcc -o /build/fwupd-1.0.4/build/tmp-introspectY0mIpA/Fwupd-2.0 /build/fwupd-1.0.4/build/tmp-introspectY0mIpA/Fwupd-2.0.o -L. -Wl,-rpath,. -Wl,--no-as-needed -lfwupd -lgobject-2.0 -lgio-2.0 -lsoup-2.4 -ljson-glib-1.0 -lglib-2.0 -L/build/fwupd-1.0.4/build/libfwupd -Wl,-rpath,/build/fwupd-1.0.4/build/libfwupd -L/nix/store/jarc6ksyzqkwa4qpxs5dg07cfqzagw8m-json-glib-1.4.2/lib -Wl,-rpath,/nix/store/jarc6ksyzqkwa4qpxs5dg07cfqzagw8m-json-glib-1.4.2/lib -L/nix/store/qag0629fzp901skyyvrjjyxh4ga66j62-libsoup-2.60.2/lib -Wl,-rpath,/nix/store/qag0629fzp901skyyvrjjyxh4ga66j62-libsoup-2.60.2/lib -L/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib -Wl,-rpath,/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib -L/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
```

## Technical details

Nixpkgs 0d20bf0287c349ff889d71c772468470026038cb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34988
