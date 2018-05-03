From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: (48) An unknown option was passed in to libcurl
Date: Thu, 03 May 2018 22:28:58 +0000
Message-ID: <39949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39949
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from curl installed from Nixpkgs `master`, commit `0f62284972aff639bc772245311446161911a985`:
```
[nix-shell:~]$ ltrace -f curl https://hackage.haskell.org/package/flexible-defaults/src/flexible-defaults.cabal 2>&1 | grep 'CURLOPT_\|unknown' | tail -n 20
[pid 9098] strcmp("CURLOPT_PROXY_SSL_VERIFYPEER", "CURLOPT_SSL_VERIFYHOST") = -3
[pid 9098] strcmp("CURLOPT_PROXY_SSL_VERIFYPEER", "CURLOPT_SSL_ENABLE_NPN") = -3
[pid 9098] strcmp("CURLOPT_PROXY_SSL_VERIFYPEER", "CURLOPT_SSL_ENABLE_ALPN") = -3
[pid 9098] strcmp("CURLOPT_PROXY_SSL_VERIFYPEER", "CURLOPT_TCP_NODELAY") = -4
[pid 9098] strcmp("CURLOPT_PROXY_SSL_VERIFYPEER", "CURLOPT_PROXY_SSL_VERIFYPEER") = 0
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_VERIFYPEER") = -16
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_VERIFYHOST") = -16
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_ENABLE_NPN") = -16
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_ENABLE_ALPN") = -16
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_TCP_NODELAY") = -17
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_PROXY_SSL_VERIFYPEER") = -13
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_PROXY_SSL_VERIFYHOST") = -13
[pid 9098] strcmp("CURLOPT_CRLF", "CURLOPT_SOCKS5_AUTH") = -16
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_VERIFYPEER") = -16
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_VERIFYHOST") = -16
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_ENABLE_NPN") = -16
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_ENABLE_ALPN") = -16
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_TCP_NODELAY") = -17
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_PROXY_SSL_VERIFYPEER") = -13
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_PROXY_SSL_VERIFYHOST") = -13
[pid 9098] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SOCKS5_AUTH") = -16
[pid 9098] curl_mfprintf(0x7fc804b574e0, 0x41a72a, 48, 0x7fc8056ab3f0curl: (48) An unknown option was passed in to libcurl

[nix-shell:~]$ which curl
/home/deepfire/.nix-profile/bin/curl

[nix-shell:~]$ ls -l /home/deepfire/.nix-profile/bin/curl                                      lrwxrwxrwx 1 root root 68 Jan  1  1970 /home/deepfire/.nix-profile/bin/curl -> /nix/store/0bh7i8xlw19vdz5yw66farn0ab92v189-curl-7.59.0-bin/bin/curl

[nix-shell:~]$ (cd ~/nixpkgs/; git log -n1)                                                    commit 0f62284972aff639bc772245311446161911a985
Author: florianjacob <accounts+github@florianjacob.de>
Date:   Thu May 3 23:38:14 2018 +0200

    matrix-synapse: 0.27.4 -> 0.28.1 (#39922)
```
It indeed looks like unexpected options are passed to `libcurl`.

### Steps to reproduce

See above.

## Technical details

NOTE: the Nixpkgs commit used is as per above, not below.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.git.94bdeac (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.03.899.c87abfae79"`
 - nixpkgs: `/home/deepfire/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39949
