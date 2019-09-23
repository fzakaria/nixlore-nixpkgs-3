From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No local socket support in Erlang
Date: Mon, 23 Sep 2019 13:47:43 +0000
Message-ID: <69298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69298
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

OTP built with Nix on non-NixOS machines do not support Unix sockets in `socket` module. Tested on macOS and Fedora.

## Reproduction

```
$ nix-shell -p erlang --run "erl -eval 'io:format(\"~p~n\",[socket:supports(local)]),init:stop().'"
Eshell V10.4.3  (abort with ^G)
false
1> 
```

## Expected

```
$ nix-shell -p erlang --run "erl -eval 'io:format(\"~p~n\",[socket:supports(local)]),init:stop().'"
Eshell V10.4.3  (abort with ^G)
true
1> 
```

## Additional metadata

The check is compile time check whether the `AF_LOCAL` macro is defined. For whatever reason there is, this value seems to be unset when building Erlang.

## Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(hauleth): `"darwin, nixpkgs-20.03pre193309.c4196cca9ac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/hauleth/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - erlang
  - erlangR22
  # and all related Elixir versions
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69298
