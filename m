From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua 5.2 does not ship "loadstring" but on debian it does
Date: Sun, 11 Mar 2018 17:44:03 +0000
Message-ID: <36816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36816
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS, I get this with lua 5.2:

```
$ lua
Lua 5.2.3  Copyright (C) 1994-2013 Lua.org, PUC-Rio
> loadstring("1 + 1")
stdin:1: attempt to call global 'loadstring' (a nil value)
stack traceback:
	stdin:1: in main chunk
	[C]: in ?
```

On debian (jessy and stretch) it works, though:

```
deagol ~ $ lua5.2 
   Lua 5.2.3  Copyright (C) 1994-2013 Lua.org, PUC-Rio
   > loadstring( "1 + 1" )
   >
   > loadstring( "print( 'OK')" )()
   OK
```

(see also https://github.com/lumail/lumail/issues/348#issuecomment-372133003)

It seems that either debian ships some additional lua scripts which "automagically" fix this, or we do something wrong?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.19, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36816
