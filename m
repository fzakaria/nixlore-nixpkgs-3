From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat can't install python.so on nixos-unstable
Date: Fri, 15 Dec 2017 01:58:40 +0000
Message-ID: <32692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32692
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
-- Installing: /nix/store/k9nm3xqsranchc2hqmxcdq1l0rcnyxfk-weechat-1.9.1/share/man/ru/man1/weechat.1
-- Installing: /nix/store/k9nm3xqsranchc2hqmxcdq1l0rcnyxfk-weechat-1.9.1/share/doc/weechat/weechat_quickstart.ru.html
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I. -I./../include -DHAVE_all_vecs -DBINDIR=\"/nix/store/f6ib3cq1byvqi2n731h5p4cs2pc8sczj-gdb-8.0.1/bin\" -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Wstack-usage=262144 -g -O2 -MT corefile.lo -MD -MP -MF .deps/corefile.Tpo -c corefile.c -o corefile.o
mv: cannot stat '/nix/store/k9nm3xqsranchc2hqmxcdq1l0rcnyxfk-weechat-1.9.1/lib/weechat/plugins/python.so': No such file or directory
builder for ‘/nix/store/d3qw6nb8f1nn43fsrska8ynd3nrwg7lm-weechat-1.9.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/s7d5ym62mrgnr5sd9d3d6rjsywz6pckf-weechat.drv’: 1 dependencies couldn't be built
```


### Steps to reproduce
In my case I just ran home-manager switch.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
  - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03pre121931.561de381bcc (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2378.af7e47921c4"`
 - channels(teto): `"nixos-18.03pre121925.3eccd0b11d1"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32692
