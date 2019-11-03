From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Spotify 1.0.96.181 -> 1.1.10.546
Date: Sun, 03 Nov 2019 12:03:48 +0000
Message-ID: <72596.c549129885@nixpkgs.nixlore.dev>
In-Reply-To: <72596@nixpkgs.nixlore.dev>
References: <72596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72596#issuecomment-549129885
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `patchelf --print-needed` on the new and old binary suggests there is only `libresolv.so.2` which is new, but that is included in `libc` afaik:
```
$ diff -y patchelf-old patchelf-new
libasound.so.2							libasound.so.2
libresolv.so.2						      <
libcurl-gnutls.so.4						libcurl-gnutls.so.4
libdl.so.2							libdl.so.2
libatomic.so.1							libatomic.so.1
libm.so.6							libm.so.6
libX11.so.6							libX11.so.6
libcef.so							libcef.so
libz.so.1							libz.so.1
libpthread.so.0							libpthread.so.0
librt.so.1							librt.so.1
libglib-2.0.so.0						libglib-2.0.so.0
libgtk-x11-2.0.so.0						libgtk-x11-2.0.so.0
libgdk-x11-2.0.so.0						libgdk-x11-2.0.so.0
libatk-1.0.so.0							libatk-1.0.so.0
libgio-2.0.so.0							libgio-2.0.so.0
libpangoft2-1.0.so.0						libpangoft2-1.0.so.0
libpangocairo-1.0.so.0						libpangocairo-1.0.so.0
libgdk_pixbuf-2.0.so.0						libgdk_pixbuf-2.0.so.0
libcairo.so.2							libcairo.so.2
libpango-1.0.so.0						libpango-1.0.so.0
libfontconfig.so.1						libfontconfig.so.1
libgobject-2.0.so.0						libgobject-2.0.so.0
libfreetype.so.6						libfreetype.so.6
libgcc_s.so.1							libgcc_s.so.1
libc.so.6							libc.so.6
```
Diffing the `ldd` output of the old and new binary indicates there is only `libatspi.so.0` which is new while `libresolv.so.2` is not needed anymore:
```
$ diff -y ldd-old ldd-new          
	/nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.2 |		/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.2
	libX11-xcb.so.1 => not found					libX11-xcb.so.1 => not found
	libX11.so.6 => not found					libX11.so.6 => not found
	libX11.so.6 => not found					libX11.so.6 => not found
	libXcomposite.so.1 => not found					libXcomposite.so.1 => not found
	libXcursor.so.1 => not found					libXcursor.so.1 => not found
	libXdamage.so.1 => not found					libXdamage.so.1 => not found
	libXext.so.6 => not found					libXext.so.6 => not found
	libXfixes.so.3 => not found					libXfixes.so.3 => not found
	libXi.so.6 => not found						libXi.so.6 => not found
	libXrandr.so.2 => not found					libXrandr.so.2 => not found
	libXrender.so.1 => not found					libXrender.so.1 => not found
	libXss.so.1 => not found					libXss.so.1 => not found
	libXtst.so.6 => not found					libXtst.so.6 => not found
	libasound.so.2 => not found					libasound.so.2 => not found
	libasound.so.2 => not found					libasound.so.2 => not found
	libatk-1.0.so.0 => not found					libatk-1.0.so.0 => not found
	libatk-1.0.so.0 => not found					libatk-1.0.so.0 => not found
	libatk-bridge-2.0.so.0 => not found				libatk-bridge-2.0.so.0 => not found
	libatomic.so.1 => not found					libatomic.so.1 => not found
	libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k |		libatspi.so.0 => not found
							      >		libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k
	libcairo.so.2 => not found					libcairo.so.2 => not found
	libcef.so => /nix/store/6a7r0pfr2srqf7hjj5akw636rdxaq |		libcef.so => /nix/store/8pr23qkga31sf0ma40107a7dnzpk0
	libcurl-gnutls.so.4 => not found				libcurl-gnutls.so.4 => not found
	libdbus-1.so.3 => not found					libdbus-1.so.3 => not found
	libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3 |		libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3
	libexpat.so.1 => not found					libexpat.so.1 => not found
	libfontconfig.so.1 => not found					libfontconfig.so.1 => not found
	libfontconfig.so.1 => not found					libfontconfig.so.1 => not found
	libfreetype.so.6 => not found					libfreetype.so.6 => not found
	libgcc_s.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a7 |		libgcc_s.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a7
	libgdk-x11-2.0.so.0 => not found				libgdk-x11-2.0.so.0 => not found
	libgdk_pixbuf-2.0.so.0 => not found				libgdk_pixbuf-2.0.so.0 => not found
	libgio-2.0.so.0 => not found					libgio-2.0.so.0 => not found
	libgio-2.0.so.0 => not found					libgio-2.0.so.0 => not found
	libglib-2.0.so.0 => not found					libglib-2.0.so.0 => not found
	libglib-2.0.so.0 => not found					libglib-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found				libgobject-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found				libgobject-2.0.so.0 => not found
	libgtk-x11-2.0.so.0 => not found				libgtk-x11-2.0.so.0 => not found
	libm.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k |		libm.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k
	libnspr4.so => not found					libnspr4.so => not found
	libnss3.so => not found						libnss3.so => not found
	libnssutil3.so => not found					libnssutil3.so => not found
	libpango-1.0.so.0 => not found					libpango-1.0.so.0 => not found
	libpango-1.0.so.0 => not found					libpango-1.0.so.0 => not found
	libpangocairo-1.0.so.0 => not found				libpangocairo-1.0.so.0 => not found
	libpangocairo-1.0.so.0 => not found				libpangocairo-1.0.so.0 => not found
	libpangoft2-1.0.so.0 => not found				libpangoft2-1.0.so.0 => not found
	libpthread.so.0 => /nix/store/pnd2kl27sag76h23wa5kl95 |		libpthread.so.0 => /nix/store/pnd2kl27sag76h23wa5kl95
	libresolv.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a |		librt.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3
	librt.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3 <
	libsmime3.so => not found					libsmime3.so => not found
	libxcb.so.1 => not found					libxcb.so.1 => not found
	libz.so.1 => not found						libz.so.1 => not found
	linux-vdso.so.1 (0x00007fffba933000)		      |		linux-vdso.so.1 (0x00007fffda333000)
```
`libatspi.so.0` seems to come from `at-spi2-core.out`:
```
$ nix-locate libatspi.so.0 --top-level
at-spi2-core.out                                      0 s /nix/store/pzmfn425raph0flmaxidf0nbsma4pib4-at-spi2-core-2.32.1/lib/libatspi.so.0
```
Since that was a new dependency, maybe that's where the problem is coming from?

(As you can probably tell by now, I'm still a noob with all this, any hints are appreciated)
