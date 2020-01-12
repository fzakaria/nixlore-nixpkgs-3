From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Sun, 12 Jan 2020 14:02:42 +0000
Message-ID: <69396.c573418245@nixpkgs.nixlore.dev>
In-Reply-To: <69396@nixpkgs.nixlore.dev>
References: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396#issuecomment-573418245
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bin/activate` tries to clear the potential command hashing for zsh and bash (see `hash [-lr] [-p filename] [-dt] [name]` in `bash(1)`). When using bash from the nixos module through `programs.bash` hashing is disabled per default, which makes a lot of sense for nix/os. This can be briefly tested doing something like;
```
$ set -o | grep hash
hashall        	off
```
A quick workaround could be adding `set -h` to the `shellHook` if, nix-shell is used.
I think this is likely something that should be fixed upstream by checking before trying to clear the cache and is more of a cosmetic issue.
