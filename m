From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Fri, 10 Jul 2020 15:19:20 +0000
Message-ID: <86730.c656730719@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-656730719
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I comment out the line, I see

```ShellSession
$ nixos-option -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=$HOME/Projects/nixfiles/hosts/kaiser/configuration.nix systemd.user.services.gnome-shell-wayland.environment
Value:
{ PATH = "/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/bin:/nix/store/p8s52vp09jb4656w7ky8ihyfs45zrzpd-findutils-4.7.0/bin:/nix/store/sb3jw7cl7x08lmbwypnvlg75mfwh175h-gnugrep-3.4/bin:/nix/store/107xlqzpnr6zqi0kpw94lia5sf78z9i8-gnused-4.8/bin:/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/bin:/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/sbin:/nix/store/p8s52vp09jb4656w7ky8ihyfs45zrzpd-findutils-4.7.0/sbin:/nix/store/sb3jw7cl7x08lmbwypnvlg75mfwh175h-gnugrep-3.4/sbin:/nix/store/107xlqzpnr6zqi0kpw94lia5sf78z9i8-gnused-4.8/sbin:/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/sbin"; }
```

@hedning do you remember what that was about?

Though `TZDIR` seems to be in the environment in either case:

```ShellSession
[...]

# /nix/store/m15bnbj4bgby6s2crv7s60h9y7pzj5df-user-units/gnome-shell-wayland.service.d/overrides.conf
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1c7nfqq4l7w24y66d9dyqhldxprpfaac-glibc-locales-2.30/lib/locale/locale-archive"
Environment="TZDIR=/nix/store/2xf7xzc84pkn1g9fz3fdjq42pa5305qk-tzdata-2019c/share/zoneinfo"



ExecStart=
ExecStart=/nix/store/sibkmga5zlg749y1b9vinmbc626cdw57-gnome-shell-rt/bin/gnome-shell
```

```ShellSession
$ systemctl cat --user gnome-shell-wayland
[...]

# /nix/store/bxvsgb2xqpg8nq1hcaf64kqwin6lc2yj-user-units/gnome-shell-wayland.service.d/overrides.conf
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1c7nfqq4l7w24y66d9dyqhldxprpfaac-glibc-locales-2.30/lib/locale/locale-archive"
Environment="PATH=/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/bin:/nix/store/p8s52vp09jb4656w7ky8ihyfs45zrzpd-findutils-4.7.0/bin:/nix/store/sb3jw7cl7x08lmbwypnvlg75mfwh175h-gnugrep-3.4/bin:/nix/store/107xlqzpnr6zqi0kpw94lia5sf78z9i8-gnused-4.8/bin:/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/bin:/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/sbin:/nix/store/p8s52vp09jb4656w7ky8ihyfs45zrzpd-findutils-4.7.0/sbin:/nix/store/sb3jw7cl7x08lmbwypnvlg75mfwh175h-gnugrep-3.4/sbin:/nix/store/107xlqzpnr6zqi0kpw94lia5sf78z9i8-gnused-4.8/sbin:/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/sbin"
Environment="TZDIR=/nix/store/2xf7xzc84pkn1g9fz3fdjq42pa5305qk-tzdata-2019c/share/zoneinfo"



ExecStart=
ExecStart=/nix/store/sibkmga5zlg749y1b9vinmbc626cdw57-gnome-shell-rt/bin/gnome-shell
```
