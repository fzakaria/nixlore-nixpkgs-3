From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option doesn't handle missing attributes
Date: Mon, 08 Oct 2018 16:31:20 +0000
Message-ID: <48060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48060
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nixos-option services.foo 
error: attribute 'foo' missing
This attribute set contains:
/run/current-system/sw/bin/nixos-option: eval: line 319: syntax error near unexpected token `newline'
```
Running with verbose, produces
```
[...]
++ result='error: attribute '\''foo'\'' missing, at (string):6:55
(use '\''--show-trace'\'' to show detailed location information)'
++ exit_code=1
++ set -e
++ test 1 -eq 0
++ sed -n '
  /^error/ { s/, at (string):[0-9]*:[0-9]*//; p; };
  /^warning: Nix search path/ { p; };
'
error: attribute 'foo' missing
++ exit_code=1
+ result=
++ attrNames ''
+ names='<PRIMOP>'
+ echo 'This attribute set contains:'
This attribute set contains:
+ nixMap escapeQuotes '<PRIMOP>'
+ local fun=escapeQuotes
+ local 'list=<PRIMOP>'
+ local elem
+ for elem in $list
+ test '<PRIMOP>' = '[' -o '<PRIMOP>' = ']'
+ escapeQuotes '<PRIMOP>'
+ eval echo '<PRIMOP>'
/run/current-system/sw/bin/nixos-option: eval: line 319: syntax error near unexpected token `newline'

```
### Steps to reproduce

Run nixos-option on a config path that doesn't exist.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.git.2998eba (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(lorne): `""`
 - channels(root): `"nixos-18.09.783.299814b385d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48060
