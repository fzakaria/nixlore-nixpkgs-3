From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $PATH is incorrect when running fish in a nix-shell
Date: Sun, 25 Sep 2016 08:17:00 +0000
Message-ID: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting a fish shell after dropping in a nix-shell, the `PATH` environment variable is improperly set. This makes fish unusable for my use case with nix-shell.
### Steps to reproduce

Say I have the following `default.nix` file in directory :
``` nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "whatever";
  buildInputs = [
    whatever-dependency
  ];
}
```
In the same directory, if I do `nix-shell`, I drop into a bash shell where the bin path of `whatever-dependency` is added to the `PATH` environment variable (if applicable).
However, if I start a fish shell from this bash instance, the `PATH` variable reverts to its default value.
The problem is the same when doing directly `nix-shell --run fish` or `nix-shell --command fish`. This doesn't cause any issue with zsh.

In the fish instance, other environment variables are properly updated. The `IN_NIX_SHELL` variable is indeed set to 1 and if you add some `shellPrompt` code in the derivation, you do inherit the proper environment. The `PATH` variable seems to be the only one affected.

I suspect that somewhere in `fish-foreign-env` we recreate the `PATH` from scratch instead of using the value of the parent shell. I might be mistaken ; I just tried fish on NixOS today and don't know much.
## Technical details
- System: 17.03.git.2b0eace (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03.git.2b0eace"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18946
