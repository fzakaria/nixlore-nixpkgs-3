From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm fails to start on 17.03, master
Date: Thu, 23 Mar 2017 19:29:25 +0000
Message-ID: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

sddm fails to start, complaining many times about being unable to find 'QtQuick'.

My configuration works on c458d7cf94ebe181665511a7daaa3cb337a04bc4 but fail on current `nixos-17.03`, `release-17.03`, and `master` branches.

It seems this was missed because the NixOS test for SDDM uses an auto-login mechanism that apparently avoids the problem.  Modifying the test to instead just let SDDM run reproduces the issue.  See below.

### Steps to reproduce

AFAIK simply adding `xserver.displayManager.sddm.enable = true;` to configuration.nix does the trick, however here's a NixOS test that demonstrates the issue.  It works for me on the mentioned good-commit above, and fails on current master:
```
import ./make-test.nix ({ pkgs, ...} : {
  name = "sddm";

  machine = { lib, ... }: {
    imports = [ ./common/user-account.nix ];
    services.xserver.enable = true;
    services.xserver.displayManager.sddm.enable = true;
    services.xserver.windowManager.default = "icewm";
    services.xserver.windowManager.icewm.enable = true;
    services.xserver.desktopManager.default = "none";
  };

  enableOCR = true;

  testScript = { nodes, ... }: let
    user = nodes.machine.config.users.extraUsers.alice;
  in ''
    startAll;
    $machine->waitForText(qr/ALICE/);
    $machine->screenshot("sddm");
    $machine->sendChars("${user.password}\n");
    $machine->waitForFile("/home/alice/.Xauthority");
    $machine->succeed("xauth merge ~alice/.Xauthority");
    $machine->waitForWindow("^IceWM ");
  '';
})
```
Save this to a file named `sddm-manual.nix` in `nixos/tests/` (next to the existing `sddm.nix` test), and execute it:
```
$ nix-build ./sddm-manual.nix
```
You'll see the QtQuick errors spewed many times before giving up.  Note that this test is a bit weak due to its OCR usage and in particular the hardcoding of 'ALICE' in caps due to the default slim theme.

LMK if you have any trouble reproducing this.

(PS: **WOW** these NixOS tests are powerful and amazing!! Haha GJ all involved :heart:)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24246
