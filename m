From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Sun, 23 Jul 2017 18:57:55 +0000
Message-ID: <27126.c317274168@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-317274168
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are thinking about how to change nixpkgs and nix-shell together to be better, I think we should consider what will happen if the users runs `bash` or `nix-shell` inside a `nix-shell`.  Here are the things I would like, which we don't have with the current setup:

1. Derivations should be able to set a `PATH` environment variable.  (The status quo is that if a derivation sets `PATH`, it overrides the `PATH` from the host system so you can't use utilities from the host from `nix-shell`, e.g. git.)
1. When you run `bash` inside a `nix-shell`, by default it should behave like a normal Linux environment does, and should start the same `bash` executable that you were already running.  (The status quo is that `nix-shell` uses the host's PATH to find `bash` when it starts, and then the derivation's `$stdenv/setup` script will add a non-interactive (i.e. unfriendly) `bash` to its `PATH`, so if the user runs `bash` again they get a different shell.)
1. Besides just using the same `bash` executable, it would be nice if child shells used the same startup files.  (The status quo is that `nix-shell` passes some arguments to bash to get it to use a special startup file that sets a particular prompt.  I'm not sure how to fix this and it's probably not a big deal.)

We can reach goals 1 and 2 in a straightforward way by making these changes:

- `nixpkgs` should set the `PATH` environment variable for its derivations and not modify `PATH` in `$stdenv/setup`.  (This lets us know what the `PATH` will have on it before we start the shell, and moving logic from shell scripts to Nix is generally good IMHO.)
- `nix-shell` should set the `PATH` for itself and the child bash process to be the `PATH` from the derivation with the `PATH` from the host system appended to it (unless `--pure` is specified, in which case ignore the `PATH` from the host system).
- `nix-shell` should use that combined `PATH` to find `bash`. (This part is easy, it would already happen by default when `nix-shell` runs `execvp("bash", ...);`)
- Also, we would want to change the `bash` that `nixpkgs` puts on the `PATH` by default so that it has readline support, because in the new setup, that `bash` would end up being used in `nix-shell`.
