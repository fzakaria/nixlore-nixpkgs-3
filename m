From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Questions / issues about cross-compiling
Date: Sat, 14 May 2016 19:29:48 +0000
Message-ID: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I've been trying to do some cross-compiling and I have a few concerns about how the system works. Please excuse me if I got something wrong or the solution already exists.

**Issue 1**
I don't see a good way to conditionally do things only when the package is cross-compiled. I'm aware of crossAttrs but I don't think this is generally a solution. I think it should be possible to do this:

```
nativeBuildInputs = [foo bar] ++ optional crossCompiling [baz];
preConfigure = ''
  foo
'' + optionalString crossCompiling ''
  baz
'';
```

**Issue 2**
When I tried to use `nativeBuildInputs=[autoconf automake]` within `crossAttrs`, the build got broken because the configure script was no longer being passed the essential --build and --host options. I suppose the cross derivation wrapper doesn't consider this possibility.

**Issue 3**
I have seen `stdenv ? cross` used as a condition for cross compiling but this is not correct most of the time, because it is also true when the native package within a cross-stdenv is being compiled!

**Issue 4**
Often you need to do this:

```
configureFlags = "--with-foo=${foo} --with-bar=${bar}"
```

But you need to have the crossDrv passed when cross compiling. I'm pretty confident it will result in the native outputs being passed in case of a cross-compiled package. There should be a way to do this transparently so that crossDrv path is passed in case of cross-compiling. Actually I think this is the primary reason why cross-compiled _NixOS_ doesn't work - it just picks up the native builds of all packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15461
