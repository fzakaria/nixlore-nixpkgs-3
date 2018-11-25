From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Sun, 25 Nov 2018 14:39:27 +0000
Message-ID: <48862.c441445299@nixpkgs.nixlore.dev>
In-Reply-To: <48862@nixpkgs.nixlore.dev>
References: <48862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48862#issuecomment-441445299
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this change, I've been unable to build `firefoxPackages.firefox.override { drmSupport = true; }`, because `ld` consistently fails linking libxul.so:

```
/nix/store/qanjz18apdwi0vl98sdrvyf4z4hv65df-gcc-wrapper-7.3.0/bin/g++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/vy07lp1grvsg4lvhmlgbw28fyxvakamm-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer  -fPIC -shared -Wl,-z,defs -Wl,--gc-sections -Wl,-h,libxul.so -o libxul.so /build/firefox-63.0.3/obj-x86_64-pc-linux-gnu/toolkit/library/libxul_so.list   -lpthread -Wl,-z,noexecstack -Wl,-z,text -Wl,-z,relro -Wl,-z,nocopyreloc -Wl,--build-id=sha1 /build/firefox-63.0.3/toolkit/library/StaticXULComponents.ld -Wl,-rpath-link,/build/firefox-63.0.3/obj-x86_64-pc-linux-gnu/dist/bin -Wl,-rpath-link,/nix/store/4pf7c8nw5i4s5dnl6ymakxpnbz4p4a8p-firefox-unwrapped-63.0.3/lib   ../../js/src/build/libjs_static.a x86_64-unknown-linux-gnu/release/libgkrust.a ../../security/sandbox/linux/libmozsandbox.so ../../config/external/lgpllibs/liblgpllibs.so ../../widget/gtk/mozgtk/stub/libmozgtk_stub.so -Wl,--version-script,symverscript  -ldl  -L/nix/store/jzbvj1l3kw5sypa9pmbsng10jc2i91nc-icu4c-59.1/lib -licui18n -licuuc -licudata -lrt -lm -lX11 -lX11-xcb -lxcb -lXcomposite -lXcursor -lXdamage -lXext -lXfixes -lXi -lXrender -L/nix/store/q6fb82838jbll27s2wzs6v6qvlk6s9yq-libffi-3.2.1/lib/../lib64 -lffi -L/nix/store/93w914f7mnhhsck2f5jwlbbxv9hgr86z-nspr-4.20/lib -lplds4 -lplc4 -lnspr4 -lpthread -ldl -lz -Wl,-rpath-link,/nix/store/yhvjkyyb0jx0vsb5pd16gr04j1rlvwbc-nss-3.39/lib64 -L/nix/store/yhvjkyyb0jx0vsb5pd16gr04j1rlvwbc-nss-3.39/lib64 -lssl3 -lsmime3 -lnss3 -lnssutil3 -L/nix/store/08x3hgx0izn4v0fsngchfmbqwlx4jqmw-sqlite-3.24.0/lib -lsqlite3 -L/nix/store/fmndsac5alw83lmm4lzrgfk7f07ri06w-freetype-2.9/lib -lfreetype -L/nix/store/f5aq9p3v96n0jdviaj6iska38z06vaqb-fontconfig-2.12.6-lib/lib -lfontconfig -ljpeg -lpng -L/nix/store/h42lfdmraqqh2l4a8n8fvcn8kbda338h-libevent-2.1.8/lib -levent -L/nix/store/h8yxiczjfij8qa7bvpsd4pyvv4qy8yfy-libvpx-1.7.0/lib -lvpx -L/nix/store/fgfrxvhz4qnzi7nl7fksn5j1sccl3sxv-pixman-0.34.0/lib -lpixman-1 -L/nix/store/720n32zm5w9nbq7zz6ibad4ab7sg3vn2-alsa-lib-1.1.7/lib -lasound -L/nix/store/9vfvinsf2blx98nqxhxgs4csna3v88jn-glib-2.56.0/lib -L/nix/store/da43a7cy7b4yxlh6da5fjdi95fh10agb-dbus-1.12.10-lib/lib -L/nix/store/6svjy9icxdalk074mgb0248r2c1wgs3k-dbus-glib-0.110/lib -ldbus-glib-1 -ldbus-1 -lgobject-2.0 -lglib-2.0 -L/nix/store/vgjgw273fl8yx6iljnagzgfzlf09rhxn-cairo-1.16.0/lib -L/nix/store/d7axxsgwsbh2isjgv813z7chnhp66v4p-pango-1.42.4/lib -L/nix/store/cp0w3abqg4f57xw04z0k53g3q3p57b3r-gdk-pixbuf-2.36.12/lib -L/nix/store/b3ca42n3vkaa85a9ivdl310izswcma4r-atk-2.28.1/lib -L/nix/store/66h9b9qanqjd848nh0cxhhn4daj5f19l-gtk+3-3.22.30/lib -lpangocairo-1.0 -lpango-1.0 -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -L/nix/store/3442fhmx7lspdi2qd4kxyc3kzpzqldik-libstartup-notification-0.12/lib -lstartup-notification-1 -lxcb-shm -lpangoft2-1.0 -lXt -lgthread-2.0
collect2: error: ld returned 1 exit status
```

I'm unable to reproduce it in nix-shell, so I'm thinking it's hitting some sort of limit in nix-daemon.  The only thing I can find is `LimitNOFILE = 4096;` in the nix-daemon unit config.

Has anyone else seen this?
