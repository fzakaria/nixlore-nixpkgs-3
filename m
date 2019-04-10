From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd cannot be cross-compiled due to pkgs.writeShellScriptBin usage
Date: Wed, 10 Apr 2019 03:44:35 +0000
Message-ID: <59245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59245
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current implementation of pkgs.writeShellScriptBin generates a shell script to be executed on the target, not the host. Looking through most of the usage in nixpkgs, it all seems fine except for the call site in nixos/modules/system/boot/stage-1.nix

I have a local patch replacing it in stage-1.nix with pkgs.writeTextFile { executable = true; ... } but I'm not sure if there's a better solution for this.

@matthewbauer @illegalprime  relevant to your interests, maybe.

### Steps to reproduce

Try to cross-compile a NixOS initrd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59245
