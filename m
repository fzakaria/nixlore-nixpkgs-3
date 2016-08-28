From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Persistant Postgresql linker error
Date: Sun, 28 Aug 2016 14:59:02 +0000
Message-ID: <17722.c242979328@nixpkgs.nixlore.dev>
In-Reply-To: <17722@nixpkgs.nixlore.dev>
References: <17722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17722#issuecomment-242979328
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't help with the link error (it looks kind of similar to #17575).

But as a workaround, you could add `postgresql postgresql.lib postgresql.out openssl` to `buildInputs` in `shell.nix` (I would also rename it to `stack-shell.nix`), then update `stack.yaml`, then `stack build`.

```
# at the bottom of stack.yaml
nix:
  enable: true
  shell-file: stack-shell.nix
```

But the way I usually build is like this:

```
nix-shell --command "cabal configure"
cabal build
```

Both `stack build` and `cabal build` set up as above work for me with your project. With `nix-build`, I got the same result as you.
