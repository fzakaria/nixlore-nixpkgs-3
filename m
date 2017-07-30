From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModuleNotFoundError when attempting to override attributes of buildPythonApplication
Date: Sun, 30 Jul 2017 13:21:38 +0000
Message-ID: <27769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27769
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to override the `postFixup` attribute for `qutebrowser`, when I try to run `qutebrowser` from the shell, I just get a `ModuleNotFoundError`.

I suspect this has something to do with `qutebrowser` using `buildPythonApplication` but I'm not too sure, there seems to be a lack of documentation on this topic.

### Steps to reproduce
Add to `configuration.nix`
```
  nixpkgs.config.packageOverrides = pkgs: {
    qutebrowser = pkgs.qutebrowser.overrideAttrs ( oldAttrs: {
      postFixup = ''
        wrapProgram $out/bin/qutebrowser \
          --add-flags "--backend webengine" \
          --add-flags "--basedir ~/.config/qutebrowser/default"
      '';
    });
  };
```
Then from a shell run `qutebrowser`
```
Traceback (most recent call last):
  File "/nix/store/rw40hhmmwf5i84rrspldlsxbbi9236sy-qutebrowser-0.11.0/bin/.qutebrowser-wrapped", line 7, in <module>
    from qutebrowser.qutebrowser import main
ModuleNotFoundError: No module named 'qutebrowser'
```
## Technical details

* System: `17.09pre111447.a7c8f5e419 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `17.09pre111447.a7c8f5e419`
* Sandboxing enabled: `false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27769
