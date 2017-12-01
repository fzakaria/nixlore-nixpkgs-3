From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No man page for ed, the standard text editor
Date: Fri, 01 Dec 2017 17:09:26 +0000
Message-ID: <32150.c348551892@nixpkgs.nixlore.dev>
In-Reply-To: <32150@nixpkgs.nixlore.dev>
References: <32150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32150#issuecomment-348551892
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The target directory is set with:

```
  installFlags = [ "DESTDIR=$(out)" ];

  configureFlags = [
    "--exec-prefix=${stdenv.cc.prefix}"
    "CC=${stdenv.cc.prefix}cc"
  ];
```
There's another configure flag, `--prefix`, that defaults to `/usr/local`. I think nix automatically replaces that by `$(out)`. Resulting in `$(out)/$(out)`.
`--exec-prefix` would default to '$(prefix)`, but since it was set, the bin files ended up in the right place.

Not setting any installFlags results in a correct tree. It basically lets nix figure it out.
```
  # installFlags = [ "DESTDIR=$(out)" ];

  configureFlags = [
    "--exec-prefix=${stdenv.cc.prefix}"
    "CC=${stdenv.cc.prefix}cc"
  ];
```
I noticed @Ericson2314 very recently replaced `stdenv.cc.prefix` by `stdenv.cc.targetPrefix'.

Todo:
- [x] Confirm it's ok to not set the `DESTDIR`
~~[ ] Check if the `FIXME` comment in the source about Darwin is solved.~~
