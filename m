From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ltrace does not show function calls to selfmade shared library
Date: Thu, 16 Aug 2018 20:39:21 +0000
Message-ID: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
(title)

### Steps to reproduce

```
//foo.c
int bar(int a) {
	return a+1;
}
```
```
//main.c
int bar(int);
int main() {
    return bar(1);
}
```
`gcc -shared -o libfoo.so foo.c`
`gcc -o main main.c -L. -lfoo -Wl,-rpath=$(pwd)`
```
$ ltrace ./m
+++ exited (status 2) +++
```
I expected to see the call to bar.

## Technical details

ltrace version 0.7.3.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.03.133065.e42c07d78a1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(mcd): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45152
