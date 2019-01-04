From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edbrowse fails to build
Date: Fri, 04 Jan 2019 22:55:17 +0000
Message-ID: <53426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53426
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`edbrowse` fails to build with the following error:
```
gcc -DEDBROWSE_ON_LINUX -Wall   -c -o http.o http.c
http.c: In function ‘ebcurl_setError’:
http.c:1558:2: error: duplicate case value
  case CURLE_SSL_CACERT:
  ^~~~
http.c:1557:2: note: previously used here
  case CURLE_PEER_FAILED_VERIFICATION:
  ^~~~
make: *** [<builtin>: http.o] Error 1
```
The two constants have the same value and are the same branch in the switch.

### Steps to reproduce

`nix-build -p edbrowse` fails on my current channel, or you can use `nix-build -E 'let nixpkgs = import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/487cbfc5634e1f89eb4a72df9ce8e425a0c999f6.tar.gz"; sha256 = "1vw710y1g5b18xjiqhlc2pi3czr1b6zm8cqbigkqz9kxpqmb5awf"; }) {}; in nixpkgs.pkgs.edbrowse'`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-13-generic, Ubuntu, 18.10 (Cosmic Cuttlefish)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(endgame): `"nixpkgs-19.03pre164964.b0f40b78513"`
 - nixpkgs: `/home/endgame/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53426
