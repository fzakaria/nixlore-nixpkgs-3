From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out why nix does not try to fetch from hydra
Date: Sat, 26 Jan 2019 19:30:23 +0000
Message-ID: <54589.c457858440@nixpkgs.nixlore.dev>
In-Reply-To: <54589@nixpkgs.nixlore.dev>
References: <54589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54589#issuecomment-457858440
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great suggestion !

I used `nix-diff` like you suggested, here is the output:
```
# nix-diff /nix/store/cgyg73dig1f0b89m6vsiqg4znj1sw88i-openjdk-8u202bga.drv /nix/store/alsikfb2srv42sx9i9w4ngqcbifbkzjr-openjdk-8u202bga.drv
- /nix/store/cgyg73dig1f0b89m6vsiqg4znj1sw88i-openjdk-8u202bga.drv:{out}
+ /nix/store/alsikfb2srv42sx9i9w4ngqcbifbkzjr-openjdk-8u202bga.drv:{out}
• The input named `cups-2.2.6` differs
  - /nix/store/bnsh04d1h8qa4pmns7sp33k836yf0j7i-cups-2.2.6.drv:{dev}
  + /nix/store/chlgbbxw17wzjdj0d0wzma41rn24cb31-cups-2.2.6.drv:{dev}
  • The input named `avahi-0.7` differs
    - /nix/store/zm9i4jk0az5rh2xba8lfa9qlfa1xyshx-avahi-0.7.drv:{out}
    + /nix/store/k2dnbrilkbxq124h28m2afsp7gb19gda-avahi-0.7.drv:{out}
    • The input named `dbus-1.12.10` differs
      - /nix/store/8mjnyg1m4h5bm79qf4xk2ryba40ddrdf-dbus-1.12.10.drv:{dev}
      + /nix/store/jwy85zbqrm1i14ayxzkkr3dfq0q8074f-dbus-1.12.10.drv:{dev}
      • The set of input names do not match:
          + libICE-1.0.9
          + libSM-1.2.2
          + libX11-1.6.6
      • The environments do not match:
          NIX_CFLAGS_COMPILE=-DDBUS_ENABLE_X11_AUTOLAUNCH=1
          buildInputs=''
              /nix/store/q59xm8a1j9f034r323hnw5gr21h9jf9i-systemd-239.20190110-dev /nix/store/aqd938z0mbafnnanz5s4jdi1f0k7ayls-libX11-1.6.6-dev /nix/store/lmr9v4jm1l6dqnsk1031kb81isxny8ls-libICE-1.0.9-dev /nix/store/yvwjxlnd005qxy4kjnwws3cv3ayx130h-libSM-1.2.2-dev
          ''
          configureFlags=''
              --localstatedir=/var --sysconfdir=/etc --with-session-socket-dir=/tmp --with-system-pid-file=/run/dbus/pid --with-system-socket=/run/dbus/system_bus_socket --with-systemdsystemunitdir=$(out)/etc/systemd/system --with-systemduserunitdir=$(out)/etc/systemd/user --enable-user-session --datadir=/etc --libexecdir=$(out)/libexec --without-x
          ''
  • The input named `dbus-1.12.10` differs
    • These two derivations have already been compared
```
Now that I see this, I remember my system also build `avahi` derivation!

The root of the problem seems to be libdbus, in this file `pkgs/development/libraries/dbus/default.nix`, we see the reason for those differences (`x11support` is `false`), which I fall into because my device is a headless server (`  environment.noXlibs = true;`).

The real problem seems to be that jre8 `pkgs/development/compilers/openjdk/8.nix` (and probably other versions), have `cups` as unconditional dependency, whereas it only needs it when the build is not `minimal` i.e. `headless`.

Probably, it shouldn't depend on `libX11` and `libICE`, which are disabled in dbus for non x11 builds.

I will try to reproduce what is used in dbus in jre8 and report back (hopefully open a PR !).
