From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Tue, 09 Jul 2019 14:20:10 +0000
Message-ID: <64475.c509662395@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-509662395
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is coming from the binary, not NixOS - kindly provide the full error from `journalctl -e --unit undervolt.service`.

I think I know what's happening - a backslash at the end of the line is causing `systemd` to read the next arguments as a continuation of `ExecStart`. But the error doesn't happen on 19.03, so `systemd` may have changed behaviour.

Please show the generated service unit:
`cat $(systemctl show undervolt.service -p FragmentPath | cut -d= -f2)`

Mine on 19.03 looks like this:
```
[Unit]
Description=Intel Undervolting Service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/n21v70869vp3wl3c35lasy9r0dnh65sg-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/i8hgfj7pjjipn0zsqxx8ws5xv04s4nvl-undervolt-0.2.9/bin:/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin:/nix/store/krhqmaqal0gklh15rs2bwrqzz8mg9lrn-findutils-4.6.0/bin:/nix/store/wnjv27b3j6jfdl0968xpcymlc7chpqil-gnugrep-3.3/bin:/nix/store/x1khw8x0465xhkv6w31af75syyyxc65j-gnused-4.7/bin:/nix/store/b3n6imx9a3dr6ajbkdl2qidshcllssl1-systemd-239.20190219/bin:/nix/store/i8hgfj7pjjipn0zsqxx8ws5xv04s4nvl-undervolt-0.2.9/sbin:/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/sbin:/nix/store/krhqmaqal0gklh15rs2bwrqzz8mg9lrn-findutils-4.6.0/sbin:/nix/store/wnjv27b3j6jfdl0968xpcymlc7chpqil-gnugrep-3.3/sbin:/nix/store/x1khw8x0465xhkv6w31af75syyyxc65j-gnused-4.7/sbin:/nix/store/b3n6imx9a3dr6ajbkdl2qidshcllssl1-systemd-239.20190219/sbin"
Environment="TZDIR=/nix/store/0l3kl1z6zsh3x8d4372x2c1kzsdxnj86-tzdata-2019a/share/zoneinfo"



ExecStart=/nix/store/i8hgfj7pjjipn0zsqxx8ws5xv04s4nvl-undervolt-0.2.9/bin/undervolt \
   \
   \
   \
   \
   \
   \
   \
   \
  

Restart=no
Type=oneshot

```
