From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Statically linking readline fails
Date: Thu, 27 Apr 2017 14:43:51 +0000
Message-ID: <25267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25267
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Statically linking a binary with static readline library fails: `undefined reference to 'readline'` with `LDFLAGS=-static -lreadline`.

### Steps to reproduce

shell.nix:
```nix
with import <nixpkgs> {};
let
  static = makeStaticLibraries stdenv;
  readline = pkgs.readline.override { stdenv = static; };
in
stdenv.mkDerivation {
  name = "project";
  hardeningDisable = [ "all" ];
  buildInputs = [ glibc.static readline ];
}
```
main.c:
```C
#include <stdlib.h>
#include <stdio.h>
#include <readline/readline.h>

int main(int argc, char *argv[])
{
	char *line = NULL;
	line = readline("");
	free(line);
	return EXIT_SUCCESS;
}
```
```bash
nix-shell
gcc -static -lreadline main.c 
/run/user/1000/ccKRapZ8.o: In function `main':
main.c:(.text+0x1d): undefined reference to `readline'
collect2: error: ld returned 1 exit status
```
## Technical details

* System: NixOS: 17.03.1051.090ffd5fab (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.1051.090ffd5fa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25267
