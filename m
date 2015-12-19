From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 19 Dec 2015 22:19:30 +0000
Message-ID: <11558.c166030649@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-166030649
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `im-ibus.so` is using a too old version of `glib`.

Does `ldd /run/current-system/sw/lib/gtk-2.0/2.10.0/immodules/im-ibus.so | grep glib` gives any interesting information?

For reference, here is the result on a machine where `ibus` works well in terminator and firefox:

```
ldd /run/current-system/sw/lib/gtk-2.0/2.10.0/immodules/im-ibus.so | grep glib
        librt.so.1 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/librt.so.1 (0x00007f3833bdb000)
        libgthread-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgthread-2.0.so.0 (0x00007f3832ed4000)
        libm.so.6 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libm.so.6 (0x00007f3832023000)
        libgio-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgio-2.0.so.0 (0x00007f38317f2000)
        libgmodule-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgmodule-2.0.so.0 (0x00007f38315ee000)
        libdl.so.2 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libdl.so.2 (0x00007f38313ea000)
        libresolv.so.2 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libresolv.so.2 (0x00007f3830fba000)
        libgobject-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgobject-2.0.so.0 (0x00007f3830d69000)
        libglib-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libglib-2.0.so.0 (0x00007f3830828000)
        libpthread.so.0 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libpthread.so.0 (0x00007f383060b000)
        libc.so.6 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libc.so.6 (0x00007f383026b000)
        /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x000055e08937b000)
```
