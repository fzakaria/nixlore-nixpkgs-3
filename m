From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Mon, 24 Dec 2018 23:07:29 +0000
Message-ID: <50953.c449777169@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-449777169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2018.10 requires an unreleased ostree patch for https://github.com/projectatomic/rpm-ostree/pull/1660.

The linking issue persists, @jlebon:

```
*** Warning: Linking the shared library librpmostree-1.la against the
*** static library /build/rpm-ostree-2018.10/target/release/librpmostree_rust.a is not portable!
  CC       src/daemon/librpmostreed_la-rpmostreed-daemon.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-utils.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-sysroot.lo
  CC       src/daemon/librpmostreed_la-rpmostree-sysroot-core.lo
  CC       src/daemon/librpmostreed_la-rpmostree-sysroot-upgrader.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-errors.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-deployment-utils.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-transaction.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-transaction-monitor.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-transaction-types.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-transaction-livefs.lo
  CC       src/daemon/librpmostreed_la-rpmostree-package-variants.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-os.lo
  CC       src/daemon/librpmostreed_la-rpmostreed-os-experimental.lo
  CC       librpmostreed_la-rpm-ostreed-generated.lo
  CCLD     librpmostreed.la
ar: `u' modifier ignored since `D' is the default (see `U')
  CCLD     rpm-ostree
  CC       tests/common/libtest_la-libtest.lo
  CCLD     libtest.la
ar: `u' modifier ignored since `D' is the default (see `U')
sed -e 's,[@]libexecdir[@],/nix/store/lifpyp42l64vjknckk0pjp4h7vk68g8d-rpm-ostree-2018.10/libexec,g' -e 's,[@]primaryname[@],rpm-ostree,g' -e 's,[@]bindir[@],/nix/store/lifpyp42l64vjknckk0pjp4h7vk68g8d-rpm-ostree-2018.10/bin,g'  src/daemon/rpm-ostreed-stub.sh.in > rpm-ostreed.tmp && mv rpm-ostreed.tmp rpm-ostreed
  GEN      rpm-ostree.1
  GEN      rpm-ostreed.conf.5
  GEN      rpm-ostreed-automatic.service.8
  GISCAN   RpmOstree-1.0.gir
/nix/store/mhrgz6k0rhgfmv9gfbwin87whkr1s5vd-glib-2.58.1-dev/include/glib-2.0/gobject/gobject.h:725: syntax error, unexpected ')' in '    ((__typeof__(new_object)) (g_object_ref) (new_object));' at ')'
/nix/store/jdlb06c0kp6sms277xcclfr3gdl8pb9r-binutils-2.30/bin/ld: warning: libcurl.so.4, needed by ./.libs/librpmostree-1.so, not found (try using -rpath or -rpath-link)
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_info_read'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_unescape'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_reset'
./.libs/librpmostree-1.so: undefined reference to `curl_free'
./.libs/librpmostree-1.so: undefined reference to `curl_formadd'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_escape'
./.libs/librpmostree-1.so: undefined reference to `curl_slist_append'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_add_handle'
./.libs/librpmostree-1.so: undefined reference to `curl_share_strerror'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_perform'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_perform'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_cleanup'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_init'
./.libs/librpmostree-1.so: undefined reference to `curl_formfree'
./.libs/librpmostree-1.so: undefined reference to `curl_global_init'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_cleanup'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_send'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_timeout'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_remove_handle'
./.libs/librpmostree-1.so: undefined reference to `curl_multi_strerror'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_pause'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_setopt'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_version'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_recv'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_getinfo'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_easy_duphandle'
./.libs/librpmostree-1.so: undefined reference to `curl_slist_free_all'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_init'
/nix/store/5543l73ydvvhkzwsbdickzmwlibbxav7-librepo-1.9.2/lib/librepo.so: undefined reference to `curl_multi_fdset'
./.libs/librpmostree-1.so: undefined reference to `curl_easy_strerror'
collect2: error: ld returned 1 exit status
linking of temporary binary failed: Command '['/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash', './libtool', '--mode=link', '--tag=CC', '--silent', 'gcc', '-o', '/build/rpm-ostree-2018.10/tmp-introspectld1du685/RpmOstree-1.0', '-export-dynamic', '-g', '-O2', '/build/rpm-ostree-2018.10/tmp-introspectld1du685/RpmOstree-1.0.o', '-L.', 'librpmostree-1.la', '-L/nix/store/1m73xy2036f3lpyizgmsclab9si27lxj-glib-2.58.1/lib', '-lgio-2.0', '-lgobject-2.0', '-Wl,--export-dynamic', '-lgmodule-2.0', '-pthread', '-lglib-2.0']' returned non-zero exit status 1.
make[2]: *** [/nix/store/a1a7nkjs0962p14cr1fnxblj6nhpj7z8-gobject-introspection-1.58.1-dev/share/gobject-introspection-1.0/Makefile.introspection:156: RpmOstree-1.0.gir] Error 1
make[2]: Leaving directory '/build/rpm-ostree-2018.10'
make[1]: *** [Makefile:4270: all-recursive] Error 1
make[1]: Leaving directory '/build/rpm-ostree-2018.10'
make: *** [Makefile:1778: all] Error 2
```
