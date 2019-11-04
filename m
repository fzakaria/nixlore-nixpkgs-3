From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpasswdserver broken on 19.09
Date: Mon, 04 Nov 2019 15:02:53 +0000
Message-ID: <72150.c549394698@nixpkgs.nixlore.dev>
In-Reply-To: <72150@nixpkgs.nixlore.dev>
References: <72150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72150#issuecomment-549394698
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the backtrace of `/nix/store/8l2x0ggrah0xx3n9i7pgpmxihphgx62w-kio-5.61.0/libexec/kf5/kiod5` in my case:

```
#0  0x00007f295e7c3be0 in raise () from /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6
#1  0x00007f295e7c4dc1 in abort () from /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6
#2  0x00007f295ef0c087 in QMessageLogger::fatal(char const*, ...) const () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Core.so.5
#3  0x00007f295f6270db in QGuiApplicationPrivate::createPlatformIntegration() () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Gui.so.5
#4  0x00007f295f62759d in QGuiApplicationPrivate::createEventDispatcher() () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Gui.so.5
#5  0x00007f295f10e725 in QCoreApplicationPrivate::init() () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Core.so.5
#6  0x00007f295f628daf in QGuiApplicationPrivate::init() () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Gui.so.5
#7  0x00007f295fc25ed9 in QApplicationPrivate::init() () from /nix/store/jl5jwgayvfarvh1c2qdfv3wl5sc39iyk-qtbase-5.12.3/lib/libQt5Widgets.so.5
#8  0x0000000000403486 in main ()
```
