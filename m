From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pinentry: add GNOME frontend
Date: Tue, 18 Jul 2017 19:27:58 +0000
Message-ID: <27468.c316171479@nixpkgs.nixlore.dev>
In-Reply-To: <27468@nixpkgs.nixlore.dev>
References: <27468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-316171479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As previously, the `gnupg-agent` accesses incorrect path when I try to sign something:
```
gpg-agent[15706]: can't connect to the PIN entry module '/usr/bin/pinentry-gnome3': IPC connect call failed
```
I am installing `gnupg` with `pinentry_gnome`.

Using the following override
```nix
{
  nixpkgs.config.packageOverrides = {
    gnupg = gnupg.override {
      pinentry = pinentry_gnome;
    };
  };
}
```
I see this when building:
```
[...]
Default pinentry:  /nix/store/i1sjd69zjgpy04z7jda0m2g65wdd8hbw-pinentry-1.0.0/bin/pinentry
[...]
gcc -DHAVE_CONFIG_H -I. -I..  -DLOCALEDIR=\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/share/locale\" -DGNUPG_BINDIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/bin\"" -DGNUPG_LIBEXECDIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/libexec\"" -DGNUPG_LIBDIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/lib/gnupg\"" -DGNUPG_DATADIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/share/gnupg\"" -DGNUPG_SYSCONFDIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/etc/gnupg\"" -DGNUPG_LOCALSTATEDIR="\"/nix/store/krdf8zvqwx90h0lskg1kd82k3y5bafvw-gnupg-2.1.21/var\""  -DGNUPG_DEFAULT_PINENTRY="\"/nix/store/i1sjd69zjgpy04z7jda0m2g65wdd8hbw-pinentry-1.0.0/bin/pinentry\""      -I/nix/store/5kx4d0zwj2236ng23kw2ws7z4qfqz2bz-libgcrypt-1.7.8-dev/include -I/nix/store/35pds3b8fv4bviaspmm7a5qfwplw5c0r-libgpg-error-1.27-dev/include -I/nix/store/b5rln46cxmsjcl0mbxmxa7ldmah918d8-libassuan-2.4.3-dev/include -I/nix/store/35pds3b8fv4bviaspmm7a5qfwplw5c0r-libgpg-error-1.27-dev/include -I/nix/store/6z896znj5ih72m5knawz2xw1vmpin3c4-libksba-1.3.5-dev/include -I/nix/store/35pds3b8fv4bviaspmm7a5qfwplw5c0r-libgpg-error-1.27-dev/include -I/nix/store/b5rln46cxmsjcl0mbxmxa7ldmah918d8-libassuan-2.4.3-dev/include -I/nix/store/35pds3b8fv4bviaspmm7a5qfwplw5c0r-libgpg-error-1.27-dev/include -DWITHOUT_NPTH=1 -Wall -Wno-pointer-sign -Wpointer-arith  -g -O2 -c -o libcommon_a-mapstrings.o `test -f 'mapstrings.c' || echo './'`mapstrings.c
[...]
```
cc @ttuegel
