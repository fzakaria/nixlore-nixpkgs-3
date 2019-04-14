From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Sun, 14 Apr 2019 19:05:11 +0000
Message-ID: <22188.c483042219@nixpkgs.nixlore.dev>
In-Reply-To: <22188@nixpkgs.nixlore.dev>
References: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188#issuecomment-483042219
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi ! I believe I'm facing the same issue trying to build a different package. I can see other libraries being found, either using `cmake` or `pkg-config` to find them, but not `libedata*` libraries.

Here's my derivation:
```
with import <nixpkgs> {};

stdenv.mkDerivation rec {
    name = "evolution-decsync";
    version = "1.0.1";
    src = fetchFromGitHub {
        owner = "39aldo39";
        repo = "Evolution-DecSync";
        rev = "v1.0.1";
        sha256 = "1a1lhrd93hln1amnqg8n2s6alg8s1492wwj9s57s0hy8lh9xlyvr";
    };

    buildInputs = [ libgee json-glib evolution-data-server gnome3.evolution];

    nativeBuildInputs = [ meson ninja vala pkg-config ];
}
```
It results in
```
Found pkg-config: /nix/store/zvxm5v15q3gpg49f482qxy06a28ry8hv-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Dependency gee-0.8 found: YES 0.20.1
Dependency json-glib-1.0 found: YES 1.4.4
Found CMake: NO
Dependency libedata-book-1.2 found: NO

meson.build:11:0: ERROR:  Could not generate cargs for libedata-book-1.2
```
Other libraries are being found but not `libedata*`

What is curious is that if I enter the shell with that derivation, `pkg-config` lists all libraries correctly:
```
[nix-shell:~/dev/dotfiles/nixos/packages/decsync-evolution]$ pkg-config --list-all | grep -i edata
libedata-book-1.2         libedatabook - Backend library for evolution address books
libedata-cal-1.2          libedata-cal - Backend library for evolution calendars
libedataserver-1.2        libedataserver - Utility library for Evolution Data Server
libedataserverui-1.2      libedataserverui - UI utility library for Evolution Data Server
```
(for `libgee`, just for comparison):
```
[nix-shell:~/dev/dotfiles/nixos/packages/decsync-evolution]$ pkg-config --list-all | grep -i gee
gee-0.8                   libgee - The GObject collection library
```
Hope this helps @k0001 - I'm happy to help debugging this but I'm kinda stuck here - let me know if I can help in any way.

thanks !
