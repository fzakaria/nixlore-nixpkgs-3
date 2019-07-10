From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot invoke gccN in nix-shell, where N = 5, 6, 8.
Date: Wed, 10 Jul 2019 07:29:03 +0000
Message-ID: <64557.c509944322@nixpkgs.nixlore.dev>
In-Reply-To: <64557@nixpkgs.nixlore.dev>
References: <64557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64557#issuecomment-509944322
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is silly. When not given a Nix expression, `nix-shell` will use the `-p` arguments and a default expression (https://github.com/NixOS/nix/issues/726) which uses `runCommand` which includes the default `stdenv`.

The only way around this is by using your own expression that does not include the default `stdenv`, e.g.:
```
$ nix-shell -E 'with import <nixpkgs> {}; runCommandNoCC "name" { buildInputs = [ gcc8 ]; } ""'
```
I strongly recommend writing a `shell.nix` in this case.

Apparently `mkShell` uses `runCommand` by default as well. That's unfortunate, I think.
