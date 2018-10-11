From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use avr-gcc
Date: Thu, 11 Oct 2018 10:44:32 +0000
Message-ID: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build the following trivial AVR example:
```
## main.c
#include <avr/sleep.h>

int main()
{
    sleep_mode();
}
```
On other Linux distros, after installing the AVR dependencies (e.g. `apt-get install build-essential gcc-avr binutils-avr avr-libc`), the source can simply be built with `avr-gcc -mmcu=atmega8 main.c`.

On NixOS, the following fails because of missing include and library paths:
```
nix-shell -p avrgcc avrlibc --run 'avr-gcc -mmcu=atmega8 main.c'
```
After manually setting the extra paths,
```
nix-shell -p avrgcc avrlibc --run '
  libc=$(nix-build --no-out-link "<nixpkgs>" -A avrlibc)
  avr-gcc -mmcu=atmega8 -I ${libc}/avr/include -L${libc}/avr/lib/avr4 main.c
'
```
I'm still getting an error:
```
/nix/store/22ds38v5pj07wg21gargk3pbrm02zicy-avr-binutils-2.31.1/bin/avr-ld: cannot find crtatmega8.o: No such file or directory
```
Note that `crtatmega8.o` exists in the libpath: `ls ${libc}/avr/lib/avr4/crtatmega8.o`

How can I build this example?
Would it be possible to make the NixOS build process as painless as in other distros?

## Environment
I'm using version `18.09.git.8cfce96` (the current 18.09 channel version)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48205
