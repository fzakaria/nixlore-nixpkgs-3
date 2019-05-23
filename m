From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passthru.updateScript is a little hard to use
Date: Thu, 23 May 2019 04:34:01 +0000
Message-ID: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`passthru.updateScript` is documented as being an executable file, but what's not immediately obvious is that this file is copied into the nix store and therefore if it does anything relative to its own location, that's not going to be very effective.

Looking through the repo I found at least one script that appears to be broken by this behavior; namely, the `dwarf-fortress` update script writes to `$(dirname "$0")/game.json`, which presumably will fail if it's actually attempted because that path is going to be in the nix store when it really wants to write to the nixpkgs working copy.

It would have been nice if `updateScript` had a mechanism by which the current directory could be set to the package's directory, but there's no existing means to do that. After some experimentation I determined that I could write something like the following:

```nix
passthru.updateScript = writeScript "update-package" ''
  #!${runtimeShell}
  set -e
  cd ${lib.strings.escapeShellArg ./.}
  ./update.sh
'';
```

This writes a new file to the nix store whose only job is to `cd` back to the working tree so it can run the real update script from the correct directory. I feel like this sort of hack really shouldn't be necessary.

I feel like the ideal behavior here is for the update script to be invoked with the current directory set to the containing directory of the file that set the `passthru.updateScript` attribute (using `builtins.unsafeGetAttrPos`). However this would likely be a backwards-incompatible change as there probably exist some update scripts that assume the current directory is the root of the repo (even though that's not at all guaranteed as I could run the update script from a subdirectory; I haven't actually confirmed but I assume the current directory is whatever the current directory was when I ran `nix-shell`). I did find at least one script that uses `git rev-parse --show-toplevel` so that script wouldn't be broken by this, but I haven't done an exhaustive survey of update scripts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61935
