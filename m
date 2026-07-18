From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Sat, 18 Jul 2026 21:33:04 +0000
Message-ID: <55201.c5013006949@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-5013006949
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm affected by the issue _on Mac_ using direnv — Macs default to a per-user TMPDIR in `/var/folders/...`, but Nix resets TMPDIR to `/tmp`. I see this both using `nix-shell` and when just using `direnv` to load the same configuration.

Yeah, on macOS, setting `TMPDIR` to static `/tmp` doesn't work because the location of default `TMPDIR` is not static. I'm using the following workaround in a wrapper script to allow e.g. `emacsclient` to find the server file.

```console
TMPDIR="$(getconf DARWIN_USER_TEMP_DIR)"
```

## Example of the issue

I'm not sure how much of this is nix shell and how much is direnv, but this is what `TMPDIR` vs `getconf DARWIN_USER_TEMP_DIR` looks like in a nix shell env created by direnv's `use flake` on macOS:

```console
$ echo $IN_NIX_SHELL
impure

$ echo $TMPDIR
/var/folders/m4/gwvz5s8j6mg02fgcm7zr28100000gn/T/nix-shell.A1dFsu

$ getconf DARWIN_USER_TEMP_DIR
/var/folders/m4/gwvz5s8j6mg02fgcm7zr28100000gn/T/
```

Outside:

```
$ echo $TMPDIR
/var/folders/m4/gwvz5s8j6mg02fgcm7zr28100000gn/T/

$ getconf DARWIN_USER_TEMP_DIR
/var/folders/m4/gwvz5s8j6mg02fgcm7zr28100000gn/T/
```

https://github.com/direnv/direnv/issues/1057
