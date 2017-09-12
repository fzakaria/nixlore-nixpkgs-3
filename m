From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.locate.pruneNames appears to have no effect
Date: Tue, 12 Sep 2017 16:06:08 +0000
Message-ID: <29279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29279
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that `services.locate.pruneNames` has no effect, even when using `mlocate`.

### Steps to reproduce

1. Add the following to /etc/nixos/configuration.nix and `nixos-rebuild switch`:
```
  services.locate = {
    enable = true;
    localuser = null;
    locate = pkgs.mlocate;
    pruneNames = [ ".git" ];
  };
```
2. Run `# systemctl start update-locatedb.service` to rebuild locatedb
3. `locate nixpkgs | grep '\.git'` (assuming you have the nixpkgs repo somewher)

**Expected:** Files in `.git` directories are pruned.
**Actual:** Files in `.git` directories are present in the result.

I was able to work around the issue by using `extraFlags = [ "-n '.git'" ]` instead of using `pruneNames`; that seems to work as expected.

From brief experiments running `updatedb` directly, it seems that the `PRUNENAMES` env var doesn't do anything (contrary to the documentation), so this may be an upstream bug.

## Technical details

* System: 17.03.1820.a0e6a891ee (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1820.a0e6a891ee"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29279
