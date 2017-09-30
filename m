From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell breaks if bash is in scope
Date: Sat, 30 Sep 2017 16:56:27 +0000
Message-ID: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Terminal handling within `nix-shell` appears to break if the `bash` derivation is in scope.

### Steps to reproduce

First verify that `nix-shell` works if `bash` isn't in scope,
```
[ben@nixos-unstable:~]$ nix-env -e bash
uninstalling ‘bash-4.4-p12’
[ben@nixos-unstable:~]$ nix-shell '<nixpkgs>' -p rr

[nix-shell:~]$ 
```
Try pressing up arrow to go back in shell history, note that it works as expected. Send mouse event to TTY (e.g. click in a mouse-capable terminal emulator), note that nothing happens.

Now try bringing `bash` into scope,
```
[ben@nixos-unstable:~]$ nix-env -i bash
installing ‘bash-4.4-p12’
[ben@nixos-unstable:~]$ nix-shell '<nixpkgs>' -p rr

\[\][nix-shell:~]$\[\] 
```
Note how prompt is mangled, pressing up arrow key results in `^[[A` being echoed to terminal instead of moving within shell history. Things are generally broken.

## Technical details

* System: `18.03pre116572.9824ca6975 (Impala)`, also confirmed on `17.03`.
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `"18.03pre116572.9824ca6975"`
* Sandboxing enabled: `build-use-sandbox = false`
* `nix-shell` version: `nix-shell (Nix) 1.11.15`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29960
