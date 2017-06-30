From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualenvwrapper hurts the $PATH
Date: Fri, 30 Jun 2017 06:05:57 +0000
Message-ID: <26982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26982
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A typical workflow when using virtualenvwrapper begins with something similar to the following:
```bash
source virtualenvwrapper.sh
```
Unfortunately when using e.g. `python3Packages.virtualenvwrapper` this can be troublesome. Consider the following, starting from a system with `gcc7` installed:
```bash
mickk@behemoth-nixos:~$ echo "$PATH"
/home/mickk/bin:/run/wrappers/bin:/etc/per-user-pkgs/mickk/bin:/home/mickk/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
mickk@behemoth-nixos:~$ gcc --version
gcc (GCC) 7.1.0
Copyright (C) 2017 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

mickk@behemoth-nixos:~$ nix-shell --command bash --pure -p bashInteractive gcc7 python3Packages.virtualenvwrapper
mickk@behemoth-nixos:~$ gcc --version
gcc (GCC) 7.1.0
Copyright (C) 2017 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

mickk@behemoth-nixos:~$ source virtualenvwrapper.sh
mickk@behemoth-nixos:~$ gcc --version
gcc (GCC) 5.4.0
Copyright (C) 2015 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

```
This is particularly annoying for a user that follows this advice from [the documentation](https://virtualenvwrapper.readthedocs.io/en/latest/):

> You will want to add the command to `source /usr/local/bin/virtualenvwrapper.sh` to your shell startup file […]

(For my part `virtualenvwrapper.sh` was being sourced at every zsh session by the Oh-My-Zsh [virtualenvwrapper plugin](https://github.com/robbyrussell/oh-my-zsh/blob/d848c94804918138375041a9f800f401bec12068/plugins/virtualenvwrapper/virtualenvwrapper.plugin.zsh#L22) that I enabled in my configuration.)

### Possible cause

As I understand it this is caused by the following, excerpted from the `python3Packages.virtualenvwrapper` derivation call in `pkgs/top-level/python-packages.nix`:
```nix
    postInstall = ''
      # This might look like a dirty hack but we can't use the makeWrapper function because
      # the wrapped file were then called via "exec". The virtualenvwrapper shell scripts
      # aren't normal executables. Instead, the user has to evaluate them.

      for file in "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh"; do
        local wrapper="$out/bin/$file"
        local wrapped="$out/bin/.$file-wrapped"
        mv "$wrapper" "$wrapped"

        # WARNING: Don't indent the lines below because that would break EOF
        cat > "$wrapper" << EOF
export PATH="$PATH:\$PATH"
export VIRTUALENVWRAPPER_PYTHONPATH="$PYTHONPATH:$(toPythonPath $out)"
source "$wrapped"
EOF

        chmod -x "$wrapped"
        chmod +x "$wrapper"
      done
    '';
```
Namely the `export PATH="$PATH:\$PATH"` line which clobbers `PATH` when the virtualenvwrapper.sh wrapper is sourced. I'm not sure what the correct remedy should be.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

  Nixos 17.09pre109180.0d4431cfe9 (Hummingbird)

* Nix version: (run `nix-env --version`)

  nix-env (Nix) 1.11.10

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

  "17.09pre109180.0d4431cfe9"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

  No.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26982
